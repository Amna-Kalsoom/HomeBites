import 'package:flutter/material.dart';
import 'splash2.dart';
import 'splash_controller.dart';

class Splash1 extends StatefulWidget {
  const Splash1({super.key});

  @override
  State<Splash1> createState() => _Splash1State();
}

class _Splash1State extends State<Splash1> {
  @override
  void initState() {
    super.initState();
    SplashController.goNextAfterDelay(context, const Splash2(), seconds: 2);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFF3E5),
      body: Center(
        child: Icon(Icons.fastfood, size: 70, color: Colors.deepOrange),
      ),
    );
  }
}
