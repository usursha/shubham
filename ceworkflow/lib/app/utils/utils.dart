import 'package:another_flushbar/flushbar.dart';
import 'package:another_flushbar/flushbar_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Utils {
  static double setAverageRating() {
    return 10.3;
  }

  //For showing toast
  static toastMessage(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
    );
  }

  static void flushBarErrorMessage(String message, BuildContext context) {
    showFlushbar(
      context: context,
      flushbar: Flushbar(
        message: message,
        forwardAnimationCurve: Curves.decelerate,
        margin: const EdgeInsets.all(15),
        duration: const Duration(seconds: 3),
        reverseAnimationCurve: Curves.easeInOut,
        icon: const Icon(Icons.error),
      )..show(context),
    );
  }

  static String? date(DateTime tm) {
    DateTime today = new DateTime.now();
    Duration oneDay = new Duration(days: 1);
    Duration twoDay = new Duration(days: 2);
    Duration oneWeek = new Duration(days: 7);
    String month;
    switch (tm.month) {
      case 1:
        month = "Jan";
        break;
      case 2:
        month = "Feb";
        break;
      case 3:
        month = "Mar";
        break;
      case 4:
        month = "Apr";
        break;
      case 5:
        month = "May";
        break;
      case 6:
        month = "Jun";
        break;
      case 7:
        month = "Jul";
        break;
      case 8:
        month = "Aug";
        break;
      case 9:
        month = "Sep";
        break;
      case 10:
        month = "Oct";
        break;
      case 11:
        month = "Nov";
        break;
      case 12:
        month = "Dec";
        break;
    }

    Duration difference = today.difference(tm);

    final DateFormat formatter =
        DateFormat.jm(); // 'jm' format specifies hours and minutes with AM/PM
    String tm12 = formatter.format(tm).toUpperCase();

    var sp = tm12.split(':');
    if (sp[0].length == 1) {
      tm12 = "0$tm12";
    }

    if (difference.compareTo(oneDay) < 1) {
      return "Today $tm12";
    } else if (difference.compareTo(twoDay) < 1) {
      return "Yesterday $tm12";
    } else if (difference.compareTo(oneWeek) < 1) {
      switch (tm.weekday) {
        case 1:
          return "Mon $tm12";
        case 2:
          return "Tue $tm12";
        case 3:
          return "Wed $tm12";
        case 4:
          return "Thu $tm12";
        case 5:
          return "Fri $tm12";
        case 6:
          return "Sat $tm12";
        case 7:
          return "Sun $tm12";
      }
    } else if (tm.year == today.year) {
      return '${tm.day}/${tm.month}/${tm.year.toString().substring(2)} $tm12';
    } else {
      return '${tm.day}/${tm.month}/${tm.year}  $tm12';
    }
  }
}
