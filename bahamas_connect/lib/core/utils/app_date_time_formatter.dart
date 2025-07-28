import 'package:intl/intl.dart';

changeDateFormat(String strDate) {
  var dateValue = DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(strDate);
  String formattedDate = DateFormat("hh:mm a dd/MM/yyyy").format(dateValue.toLocal());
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
changeDateFormatLocalHr(String strDate) {

  var dateValue = DateTime.tryParse(strDate)!.toLocal();

  String formattedDate = DateFormat("hh:mm:ss a").format(dateValue.toLocal());
  // log("this is last Check time :- ${formattedDate} and date is : $strDate");

  return formattedDate;
}
String getTimeAgoShort(String? startDate, String? completeDate) {
  if (startDate == null || startDate.isEmpty) return "Unknown";

  try {
    final parsedstartDate = DateTime.parse(startDate);
    final parsedCompleteDate = DateTime.parse(completeDate!);

    final now = DateTime.now();
    final diff = parsedCompleteDate.difference(parsedstartDate);

    if (diff.inDays >= 1) {
      int days = diff.inDays;
      return "$days ${days == 1 ? 'day' : 'days'}";
    } else if(diff.inMinutes >= 60){
      int hours = diff.inHours;
      return "$hours ${hours == 1 ? 'hour' : 'hours'} ";
    }else {
      int minutes = diff.inMinutes;
      return "$minutes ${minutes == 1 ? 'minute' : 'minutes'} ";
    }

  } catch (e) {
    return "Invalid date";
  }
}

String changeDateFormatDHA(String? strDate) {
  print(strDate);
  if (strDate == null || strDate.isEmpty) return "N/A";

  try {
    DateTime parsed = DateTime.parse(strDate);
    String formattedDate = DateFormat('d MMM, yyyy hh:mm a').format(parsed.toLocal());
    return formattedDate;
  } catch (e) {
    return "Invalid Date";
  }
}
String timeAgoSinceDate(String dateString) {
  DateTime dateTime = DateTime.parse(dateString).toLocal();
  final Duration diff = DateTime.now().difference(dateTime);

  if (diff.inSeconds < 60) return '${diff.inSeconds}s ago';
  if (diff.inMinutes < 60) return '${diff.inMinutes}min ago';
  if (diff.inHours < 24) return '${diff.inHours}hr ago';
  if (diff.inDays < 7) return '${diff.inDays} day${diff.inDays > 1 ? 's' : ''} ago';
  if (diff.inDays < 30) return '${(diff.inDays / 7).floor()} week ago';
  if (diff.inDays < 365) return '${(diff.inDays / 30).floor()} month ago';

  return '${(diff.inDays / 365).floor()} year ago';
}
String changeDateFormatUDHA(String? strDate) {
  print(strDate);
  if (strDate == null || strDate.isEmpty) return "N/A";

  try {
    DateTime parsed = DateTime.parse(strDate);
    String formattedDate = DateFormat('d MMM, yyyy hh:mm a').format(parsed.toLocal());
    return formattedDate;
  } catch (e) {
    return "Invalid Date";
  }
}
String changeDateFormatNUDHA(String? strDate) {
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
String changeDateFormatLastLogin(String? strDate) {
  print(strDate);
  if (strDate == null || strDate.isEmpty) return "N/A";

  try {
    DateTime parsed = DateTime.parse(strDate);
    String formattedDate = DateFormat('d MMM, yyyy hh:mm:ss a').format(parsed.toLocal());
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
