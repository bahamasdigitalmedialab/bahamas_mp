import 'package:intl/intl.dart';

changeDateFormat(String strDate) {
  var dateValue = DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(strDate);
  String formattedDate = DateFormat("HH:mm dd/MM/yyyy").format(dateValue);
  return formattedDate;
}

changeDateYMD(String strDate) {
  var dateValue = DateFormat("yyyy-MM-dd").parse(strDate);
  String formattedDate = DateFormat("yyyy-MM-dd").format(dateValue);
  return formattedDate;
}

changeDateFormatDDMMYYYY(String? strDate) {
  String? startDate = strDate.nullableString();
  if (startDate == null) {
    return "";
  } else {
    var dateValue = DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(startDate);
    String formattedDate = DateFormat("dd MMM yyyy").format(dateValue);
    return formattedDate;
  }
}

changeDateFormatHs(String strDate) {
  var dateValue = DateTime.tryParse(strDate)?.toLocal();
  String formattedDate = DateFormat("dd-MM-yyyy, HH:mm").format(dateValue!);
  return formattedDate;
}

changeDateFormatRs(String strDate) {
  var dateValue = DateTime.tryParse(strDate)!.toLocal();
  String formattedDate = DateFormat("MMM dd, yyyy HH:mm").format(dateValue);
  return formattedDate;
}

String changeDateFormatDHA(String? strDate) {
  print(strDate);
  if (strDate == null || strDate.isEmpty) return "N/A";

  try {
    DateTime parsed = DateTime.parse(strDate);
    String formattedDate = DateFormat('d MMM, yyyy hh:mm a').format(parsed);
    return formattedDate;
  } catch (e) {
    return "Invalid Date";
  }
}

String formatDate(String? isoString) {
  if (isoString == null || isoString.isEmpty) return "";

  try {
    DateTime dt = DateTime.parse(isoString).toLocal();
    return "${dt.day} ${_getMonth(dt.month)} ${dt.year}";
  } catch (e) {
    return "";
  }
}

String _getMonth(int month) {
  final months = [
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec"
  ];
  return months[month - 1];
}

// changeDateFormatDHA(String? strDate) {
//
// }
extension NullableString on String? {
  String? nullableString() {
    String? trimmedInput = this?.trim();
    if (trimmedInput == null || trimmedInput.isEmpty) {
      return null;
    }
    return trimmedInput;
  }
}
