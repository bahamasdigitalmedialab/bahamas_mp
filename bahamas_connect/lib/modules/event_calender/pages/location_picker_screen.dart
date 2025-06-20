import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/main.dart';
import 'package:bahamas_connect/modules/event_calender/provider/event_provider.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:location/location.dart'as location_plugin;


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

  @override
  void initState() {
    super.initState();

    // Default position (or use from search)
    _getCurrentLocation();
    initialCameraPosition = CameraPosition(
      target: LatLng(28.6139, 77.2090), // Delhi as default
      zoom: 14,
    );
  }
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

    location_plugin.PermissionStatus permission = await location.hasPermission();
    if (permission == location_plugin.PermissionStatus.denied) {
      permission = await location.requestPermission();
      if (permission != location_plugin.PermissionStatus.granted) {
        Utils.toastMessage("Location permissions denied");
        return null;
      }
    }

    try {
      final location_plugin.LocationData currentLocation = await location.getLocation();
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
    });
    final eventProvider = Provider.of<EventProvider>(context, listen: false);
    List<Placemark> placemarks = await placemarkFromCoordinates(latLng.latitude, latLng.longitude);

    if (placemarks.isNotEmpty) {
      final place = placemarks[0];
      String fullAddress = "${place.name},${place.subLocality},"
          " ${place.locality}, ${place.administrativeArea},${place.postalCode},${place.country}";
      eventProvider.setLocation(latLng.latitude.toString(), latLng.longitude.toString(), fullAddress);
eventProvider.setVenueController(fullAddress);
    }

    // Navigator.pop(context, mpEventProvider.selectedVenue);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Select Location"),

      ),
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
              Positioned(
                top: 20,
                left: 15,
                right: 15,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.5), blurRadius: 5)],
                  ),
                  child: Row(
mainAxisSize: MainAxisSize.max,
                    children: [
                      Icon(Icons.location_on_outlined),
                      SizedBox(width: 10),
                      Flexible(
                        child: Text(eventProvider.venue.isEmpty ?
                                              "Select venue" : eventProvider.venue,
                                                maxLines: 2,
                                                softWrap: true,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 20,

left: 75, right: 75,

                child: BahamasButton(
                  height:35,
                    onTap: () {
Navigator.pop(navKey.currentContext!);
                }, buttonText: "Submit"),
              ),
            ],
          );
        },

      ),
    );
  }
}