import 'package:flutter/material.dart';
import 'splash3.dart';
import 'splash_controller.dart';

class Splash2 extends StatefulWidget {
  const Splash2({super.key});

  @override
  State<Splash2> createState() => _Splash2State();
}

class _Splash2State extends State<Splash2> {
  @override
  void initState() {
    super.initState();
    SplashController.goNextAfterDelay(context, const Splash3(), seconds: 2);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF2DF),
      body: Center(
        child: Transform.rotate(
          angle: 0.78,   // 180 degree rotation
          child: Icon(
            Icons.fastfood,
            size: 100,
            color: const Color(0xffFF3D00),
          ),
        ),
      ),
    );
  }
}
