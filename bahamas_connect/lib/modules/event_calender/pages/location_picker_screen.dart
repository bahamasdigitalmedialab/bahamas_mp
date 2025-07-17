import 'dart:developer';

import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/main.dart';
import 'package:bahamas_connect/modules/event_calender/provider/event_provider.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:provider/provider.dart';
import 'package:location/location.dart' as location_plugin;
import '../../../core/utils/utils.dart';

class MapPickerScreen extends StatefulWidget {
  @override
  State<MapPickerScreen> createState() => _MapPickerScreenState();
}

class _MapPickerScreenState extends State<MapPickerScreen> {
  late GoogleMapController mapController;
  late CameraPosition initialCameraPosition;
  LatLng? selectedLocation;
  LatLng? currentLatLng;

  final TextEditingController _searchController = TextEditingController();
  List<PlacePrediction> predictions = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
    initialCameraPosition = CameraPosition(
      target: LatLng(28.6139, 77.2090), // Default: Delhi
      zoom: 14,
    );
    _searchController.addListener(_onSearchChanged);
  }

  final googleMapKey = "AIzaSyDQ2DCe8qS4qVCkMtRZRnZZ_TF2qq1HSvs";
  Future<LatLng?> getCurrentLocation() async {
    final location = location_plugin.Location();

    bool serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        Utils.toastMessage("Location services are disabled.");
        return null;
      }
    }

    location_plugin.PermissionStatus permission =
        await location.hasPermission();
    if (permission == location_plugin.PermissionStatus.denied) {
      permission = await location.requestPermission();
      if (permission != location_plugin.PermissionStatus.granted) {
        Utils.toastMessage("Location permissions denied");
        return null;
      }
    }

    try {
      final location_plugin.LocationData currentLocation =
          await location.getLocation();
      return LatLng(currentLocation.latitude!, currentLocation.longitude!);
    } catch (e) {
      print("Error fetching location: $e");
      return null;
    }
  }

  Future<void> _getCurrentLocation() async {
    final latLng = await getCurrentLocation();
    if (latLng != null) {
      setState(() {
        currentLatLng = latLng;
      });

      mapController.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: latLng,
            zoom: 15,
          ),
        ),
      );
    }
  }

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  void _onTap(LatLng latLng) async {
    setState(() {
      selectedLocation = latLng;
      log("these are lat long : ${selectedLocation?.latitude}");
    });
    final eventProvider = Provider.of<EventProvider>(context, listen: false);
    List<Placemark> placemarks =
        await placemarkFromCoordinates(latLng.latitude, latLng.longitude);

    if (placemarks.isNotEmpty) {
      final place = placemarks[0];
      String fullAddress = "${place.name}, ${place.subLocality}, "
          "${place.locality}, ${place.administrativeArea}, ${place.postalCode}, ${place.country}";
      eventProvider.setLocation(
          latLng.latitude.toString(), latLng.longitude.toString(), fullAddress);
      eventProvider.setVenueController(fullAddress);
    }
  }

  Future<void> _searchLocation(String query) async {
    if (query.isEmpty) {
      setState(() {
        predictions.clear();
      });
      return;
    }

    setState(() {
      isLoading = true;
      predictions.clear();
    });

    final url =
        "https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$query&key=$googleMapKey";

    try {
      final response = await http.get(Uri.parse(url));
      final data = json.decode(response.body);

      if (data['status'] == 'OK') {
        var list = data['predictions'] as List;
        setState(() {
          predictions = list.map((i) => PlacePrediction.fromJson(i)).toList();
        });
      }
    } catch (e) {
      print("Error fetching places: $e");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void _onSearchChanged() {
    final query = _searchController.text;
    if (query.length > 2) {
      _searchLocation(query);
    }
  }

  Future<void> _onSuggestionSelected(PlacePrediction prediction) async {
    setState(() {
      _searchController.text = prediction.description;
      predictions.clear();
    });

    final detailsUrl =
        "https://maps.googleapis.com/maps/api/place/details/json?place_id=${prediction.placeId}&key=$googleMapKey";

    try {
      final response = await http.get(Uri.parse(detailsUrl));
      final data = json.decode(response.body);

      if (data['status'] == 'OK') {
        final result = data['result'];
        final geometry = result['geometry']['location'];

        final lat = geometry['lat'];
        final lng = geometry['lng'];
        final latLng = LatLng(lat, lng);

        setState(() {
          selectedLocation = latLng;
        });

        mapController.animateCamera(CameraUpdate.newLatLngZoom(latLng, 15));

        final eventProvider =
            Provider.of<EventProvider>(context, listen: false);
        eventProvider.setLocation(
            lat.toString(), lng.toString(), prediction.description);
        eventProvider.setVenueController(prediction.description);
      }
    } catch (e) {
      Utils.toastMessage("Failed to fetch place details");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Select Location")),
      body: Consumer<EventProvider>(
        builder: (context, eventProvider, child) {
          return Stack(
            children: [
              GoogleMap(
                onMapCreated: _onMapCreated,
                initialCameraPosition: initialCameraPosition,
                onTap: _onTap,
                markers: selectedLocation != null
                    ? {
                        Marker(
                          markerId: MarkerId("selected"),
                          position: selectedLocation!,
                          infoWindow: InfoWindow(title: "Selected Location"),
                        )
                      }
                    : {},
              ),

              // Search Bar

              // Selected Venue Display
              Positioned(
                top: 10,
                left: 16,
                right: 16,
                child: Column(
                  children: [
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      margin: EdgeInsets.only(bottom: 15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              blurRadius: 5)
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Icon(Icons.location_on_outlined),
                          SizedBox(width: 10),
                          Flexible(
                            child: Text(
                              eventProvider.venue.isEmpty
                                  ? "Selected venue"
                                  : eventProvider.venue,
                              maxLines: 2,
                              softWrap: true,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Material(
                      elevation: 4,
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextField(
                              controller: _searchController,
                              decoration: InputDecoration(
                                hintText: "Search location...",
                                border: InputBorder.none,
                                icon: Icon(Icons.search),
                                isDense: true,
                              ),
                              style: TextStyle(fontSize: 16),
                            ),
                            if (isLoading)
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: LinearProgressIndicator(),
                              ),
                            if (predictions.isNotEmpty)
                              ListView.builder(
                                shrinkWrap: true,
                                itemCount: predictions.length,
                                itemBuilder: (context, index) {
                                  final pred = predictions[index];
                                  return ListTile(
                                    dense: true,
                                    title: Text(pred.description),
                                    onTap: () => _onSuggestionSelected(pred),
                                  );
                                },
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Submit Button
              Positioned(
                bottom: MediaQuery.of(context).padding.bottom,
                left: 75,
                right: 75,
                child: BahamasButton(
                  height: 35,
                  onTap: () {
                    Navigator.pop(navKey.currentContext!);
                  },
                  buttonText: "Submit",
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }
}

// Model class for Place Predictions
class PlacePrediction {
  final String description;
  final String placeId;

  PlacePrediction({required this.description, required this.placeId});

  factory PlacePrediction.fromJson(Map<String, dynamic> json) {
    return PlacePrediction(
      description: json['description'],
      placeId: json['place_id'],
    );
  }
}
