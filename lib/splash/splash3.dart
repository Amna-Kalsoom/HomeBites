import 'package:flutter/material.dart';
import 'splash4.dart';
import 'splash_controller.dart';

class Splash3 extends StatefulWidget {
  const Splash3({super.key});

  @override
  State<Splash3> createState() => _Splash3State();
}

class _Splash3State extends State<Splash3> {
  @override
  void initState() {
    super.initState();
    SplashController.goNextAfterDelay(context, const Splash4(), seconds: 2);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFF5722),
      body: const Center(
        child: Icon(
          Icons.fastfood,
          size: 100,
          color: const Color(0xFFFFF2DF),
        ),
      ),
    );
  }
}
