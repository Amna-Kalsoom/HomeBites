import 'package:flutter/material.dart';
import 'splash5.dart';
import 'splash_controller.dart';

class Splash4 extends StatefulWidget {
  const Splash4({super.key});

  @override
  State<Splash4> createState() => _Splash4State();
}

class _Splash4State extends State<Splash4> {
  @override
  void initState() {
    super.initState();
    SplashController.goNextAfterDelay(context, const Splash5(), seconds: 2);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFF3D00),
      body: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.fastfood,
              color: const Color(0xFFFFF2DF),
              size: 50,
            ),
            SizedBox(width: 12), // space between icon and text
            Text(
              "HomeBite",
              style: TextStyle(
                fontSize: 40,
                color: const Color(0xFFFFF2DF),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
