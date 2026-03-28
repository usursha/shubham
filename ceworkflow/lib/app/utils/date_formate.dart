
import 'package:easy_localization/easy_localization.dart';

// class DateFormatter {
  String formatDate(String dateStr) {
    if (dateStr.isNotEmpty) {
      DateTime dateTime = DateTime.parse(dateStr);
      DateFormat formatter = DateFormat('dd/MM/yyyy HH:mm');
      return formatter.format(dateTime);
    }

    return "";
  }

  DateTime formatDate2(String? dateStr) {
    if (dateStr!.isNotEmpty) {
      DateFormat inputFormat = DateFormat('dd/MM/yyyy HH:mm');
      DateTime dateTime = inputFormat.parse(dateStr);

      // DateTime dateTime = DateTime.parse(dateStr.toString());
      DateFormat formatter = DateFormat('dd MMM yy, hh:mm a');
      return dateTime;
    }

    return  DateTime.now();
  }
DateTime customFormatDate(String dateStr) {
  DateFormat inputFormat = DateFormat("dd MMM ''yy, hh.mm");
  // dateStr = dateStr.replaceAll('.', ':');
  //print("dateStr${dateStr}");

  try {
    DateTime dateTime = inputFormat.parse(dateStr);
    // DateFormat outputFormat = DateFormat('dd MMMM yyyy, hh:mm a');
    return dateTime;
  } catch (e) {
    return DateTime.now();
  }
}
// }

int dateToTimeStamp(String dateStr) {
  DateFormat inputFormat = DateFormat("dd MMM ''yy, hh.mm a");
  // dateStr = dateStr.replaceAll('.', ':');
  //print("dateStr${dateStr}");

  try {

    DateTime dateTime = inputFormat.parse(dateStr);
    // DateFormat outputFormat = DateFormat('dd MMMM yyyy, hh:mm a');
    return dateTime.toUtc().millisecondsSinceEpoch;
  } catch (e) {
    return DateTime.now().toUtc().millisecondsSinceEpoch;
  }
}

DateTime dateCompareForSort(String dateStr) {
  DateFormat inputFormat = DateFormat("dd MMM ''yy, HH.mm");
  // dateStr = dateStr.replaceAll('.', ':');
  //print("dateStr${dateStr}");

  try {

    DateTime dateTime = inputFormat.parse(dateStr);
    // DateFormat outputFormat = DateFormat('dd MMMM yyyy, hh:mm a');
    return dateTime;
  } catch (e) {
    print("Error parsing date: $e");
    return DateTime.now();
  }
}