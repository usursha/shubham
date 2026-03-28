import 'package:another_flushbar/flushbar.dart';
import 'package:monitoring/common_libs.dart';

enum FlushBarStatus { success, error, info, warning }

class AppFlushBar {
  final String? title;
  final String message;
  final FlushBarStatus status;

  const AppFlushBar({this.title, required this.message, required this.status});

  Widget show(BuildContext context) {
    Color bgColor;
    Color messageColor;
    switch (status) {
      case FlushBarStatus.success:
        bgColor = Colors.green;
        messageColor = Colors.white;
        break;
      case FlushBarStatus.error:
        bgColor = Colors.red;
        messageColor = Colors.white;
        break;
      case FlushBarStatus.info:
        bgColor = Colors.blue;
        messageColor = Colors.white;
        break;
      case FlushBarStatus.warning:
        bgColor = Colors.amber;
        messageColor = Colors.black;
        break;
    }

    var flushbar = Flushbar(
      title: title,
      message: message,
      messageColor: messageColor,
      flushbarPosition: FlushbarPosition.BOTTOM,
      flushbarStyle: FlushbarStyle.FLOATING,
      reverseAnimationCurve: Curves.decelerate,
      forwardAnimationCurve: Curves.elasticOut,
      backgroundColor: bgColor,
      // icon: Icon(
      //   Icons.check,
      //   color: Colors.greenAccent,
      // ),
    );
    flushbar.dismiss(context);
    return flushbar..show(context);
  }
}
