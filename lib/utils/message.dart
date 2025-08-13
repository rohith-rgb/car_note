import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Message {
  void showe({
    String message = 'Done',
    ToastGravity gravity = ToastGravity.BOTTOM,
    int timeInscForIosWeb = 1,
    Color backgroundColor = const Color.fromARGB(200, 33, 3, 5),
    Color textColor = Colors.white,
    double fontsize = 16.3,
  }) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: gravity,
      timeInSecForIosWeb: timeInscForIosWeb,
      backgroundColor: backgroundColor,
      textColor: textColor,
      fontSize: fontsize,
    );
  }
}
