import 'dart:async';
import 'package:flutter/material.dart';

class SplashController {
  static void goNextAfterDelay(
    BuildContext context,
    Widget next, {
    int seconds = 1,
  }) {
    Timer(Duration(seconds: seconds), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => next),
      );
    });
  }
}
