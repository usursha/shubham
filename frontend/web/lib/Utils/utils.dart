import 'package:another_flushbar/flushbar.dart';
import 'package:another_flushbar/flushbar_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:ops360/Utils/Constants/constants.dart';

import 'Constants/size.dart';

class Utils {
  static const String regexOnlyNumbers = "[^0-9]+";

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
        month = "jan";
        break;
      case 2:
        month = "feb";
        break;
      case 3:
        month = "mar";
        break;
      case 4:
        month = "apr";
        break;
      case 5:
        month = "may";
        break;
      case 6:
        month = "jun";
        break;
      case 7:
        month = "jul";
        break;
      case 8:
        month = "aug";
        break;
      case 9:
        month = "sep";
        break;
      case 10:
        month = "oct";
        break;
      case 11:
        month = "nov";
        break;
      case 12:
        month = "dec";
        break;
    }

    Duration difference = today.difference(tm);

    if (difference.compareTo(oneDay) < 1) {
      return "today ${tm.hour}:${tm.minute}";
    } else if (difference.compareTo(twoDay) < 1) {
      return "yest ${tm.hour}:${tm.minute}";
    } else if (difference.compareTo(oneWeek) < 1) {
      switch (tm.weekday) {
        case 1:
          return "mon ${tm.hour}:${tm.minute}";
        case 2:
          return "tue ${tm.hour}:${tm.minute}";
        case 3:
          return "wed ${tm.hour}:${tm.minute}";
        case 4:
          return "thu ${tm.hour}:${tm.minute}";
        case 5:
          return "fri ${tm.hour}:${tm.minute}";
        case 6:
          return "sat ${tm.hour}:${tm.minute}";
        case 7:
          return "sun ${tm.hour}:${tm.minute}";
      }
    } else if (tm.year == today.year) {
      return '${tm.day}/${tm.month}/${tm.year.toString().substring(2)} ${tm.hour}:${tm.minute}';
    } else {
      return '${tm.day}/${tm.month}/${tm.year}  ${tm.hour}:${tm.minute}';
    }
  }

  ///Returns the [DateTime] values in a human readable format
  static String timeAgo(
    dynamic input, {
    String? prefix,
  }) {
    DateTime? finalDateTime;

    if (input is DateTime) finalDateTime = input;
    if (input is int)
      finalDateTime = DateTime.fromMillisecondsSinceEpoch(input);

    ///If the input is not valid, then just return ''
    if (finalDateTime == null) return '';

    final Duration difference = DateTime.now().difference(finalDateTime);
    bool isPast = finalDateTime.millisecondsSinceEpoch <=
        DateTime.now().millisecondsSinceEpoch;
    String ago;

    if (difference.inDays > 8) {
      ago = finalDateTime.toString().substring(0, 10);
    } else if ((difference.inDays / 7).floor() >= 1) {
      ago = isPast ? '1 week ago' : '1 week';
    } else if (difference.inDays >= 2) {
      ago = isPast
          ? '${difference.inDays} days ago'
          : '${difference.inDays} days';
    } else if (difference.inDays >= 1) {
      ago = isPast ? 'Yesterday' : 'Tomorrow';
    } else if (difference.inHours >= 2) {
      ago = '${difference.inHours} hours ${isPast ? 'ago' : ''}';
    } else if (difference.inHours >= 1) {
      ago = '1 hour ${isPast ? 'ago' : ''}';
    } else if (difference.inMinutes >= 2) {
      ago = '${difference.inMinutes} minutes ${isPast ? 'ago' : ''}';
    } else if (difference.inMinutes >= 1) {
      ago = '1 minute ${isPast ? 'ago' : ''}';
    } else if (difference.inSeconds >= 3) {
      ago = '${difference.inSeconds} seconds ${isPast ? 'ago' : ''}';
    } else {
      ago = '${isPast ? 'Just now' : 'now'}';
    }
    return prefix == null ? ago : '$prefix $ago';
  }

  static String stripDialCodeSymbols(String phoneNumber) {
    if (phoneNumber.trim().isEmpty) {
      return phoneNumber;
    }

    return phoneNumber.replaceAll(RegExp(regexOnlyNumbers), '');
  }

  static String appendDialCodeSymbol(String phoneNumber) {
    if (phoneNumber.trim().isEmpty) {
      return phoneNumber;
    }

    String p = stripDialCodeSymbols(phoneNumber);
    return p.trim().isNotEmpty ? "+${p.trim()}" : phoneNumber;
  }

  static String concatTwoWords(String? word1, String? word2,
      {String separator = Separators.space}) {
    String concatenatedWord = "";

    concatenatedWord += (word1?.trim() ?? "");

    if ((word1?.trim() ?? "").trim().isNotEmpty &&
        (word2?.trim() ?? "").trim().isNotEmpty) {
      concatenatedWord += separator;
    }

    concatenatedWord += (word2?.trim() ?? "");

    return (concatenatedWord.trim());
  }

  static String concatThreeWords(String? word1, String? word2, String? word3,
      {String separator12 = Separators.space,
      String separator23 = Separators.space}) {
    String concatenatedWord = "";

    String word23 = concatTwoWords(word2, word3, separator: separator23);
    String word123 = concatTwoWords(word1, word23, separator: separator12);

    concatenatedWord = word123.trim();

    return concatenatedWord.trim();
  }

  static String concatThreeWords2(String? word1, String? word2, String? word3,
      {String separator = Separators.space}) {
    return concatThreeWords(word1, word2, word3,
        separator12: separator, separator23: separator);
  }

  static Color mixColors(Color color1, Color color2, double amount) {
    int r = ((color1.red * (1 - amount)) + (color2.red * amount)).round();
    int g = ((color1.green * (1 - amount)) + (color2.green * amount)).round();
    int b = ((color1.blue * (1 - amount)) + (color2.blue * amount)).round();
    return Color.fromARGB(255, r, g, b);
  }

  static Widget etaForTravel(
      {required String travelEta, required String travelTime}) {
    String formattedTime = ""; // Example datetime string

    try {
      DateTime dateTime = DateTime.parse(travelTime);

      formattedTime = DateFormat('hh:mm a').format(dateTime);
    } catch (e) {
      formattedTime = "";

      print("Error: ${e.toString()}");
    }
    return Text.rich(
      TextSpan(children: [
        if (travelEta.isEmpty && travelTime.isEmpty)
          TextSpan(
            text: "N/A",
            style: listValueStyle(),
          )
        else ...[
          TextSpan(
            text: "Started @ ",
            style: listValueStyle(),
          ),
          TextSpan(
            text: formattedTime.isEmpty ? "N/A" : formattedTime,
            style: listValueStyle(color: ColorWrapper.primaryColor),
          ),
          TextSpan(
            text: " Duration: ",
            style: listValueStyle(),
          ),
          TextSpan(
            text: travelEta.isEmpty ? "N/A" : "$travelEta hrs",
            style: listValueStyle(color: ColorWrapper.primaryColor),
          ),
        ],
      ]),
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
    );
  }

  static TextStyle listValueStyle({Color? color}) {
    return GoogleFonts.lato(
      fontSize: 15,
      fontWeight: AppSize.fw600,
      letterSpacing: -0.4,
      color: color ?? ColorWrapper.onLayerPrimary,
      // color: Color(0XFF2D2D2D),
    );
  }

  static Text naWidget({Color? color}) {
    return Text(
      "N/A",
      style: GoogleFonts.lato(
        fontSize: 15,
        fontWeight: AppSize.fw600,
        letterSpacing: -0.4,
        color: color ?? ColorWrapper.onLayerPrimary,
        // color: Color(0XFF2D2D2D),
      ),
    );
  }
}

class DateTimeFormatter<T> {
  String getCurrentDateTime() {
    // Format the date and time using the specified format
    String formattedDate =
        DateFormat('dd MMMM yyyy, hh:mm a').format(DateTime.now());
    return formattedDate;
  }
}
