import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart' as fl_toast;

class Toast {
  static void error(String message) {
    fl_toast.Fluttertoast.showToast(
      msg: message,
      toastLength: fl_toast.Toast.LENGTH_LONG,
      gravity: fl_toast.ToastGravity.BOTTOM,
      backgroundColor: Colors.red,
      textColor: Colors.white,
    );
  }

  static void success(String message) {
    fl_toast.Fluttertoast.showToast(
      msg: message,
      toastLength: fl_toast.Toast.LENGTH_LONG,
      gravity: fl_toast.ToastGravity.BOTTOM,
      backgroundColor: Colors.green,
      textColor: Colors.white,
    );
  }
}
