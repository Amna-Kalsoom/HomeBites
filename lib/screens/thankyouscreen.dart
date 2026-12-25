import 'package:flutter/material.dart';
import 'package:question2/screens/home/homescreen.dart'; // 👈 apni home screen import karo

class Thankyouscreen extends StatefulWidget {
  const Thankyouscreen({super.key});

  @override
  State<Thankyouscreen> createState() => _ThankyousscreenState();
}

class _ThankyousscreenState extends State<Thankyouscreen> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque, // 👈 kahin bhi tap detect kare
      onTap: () {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
          (route) => false,
        );
      },
      child: Scaffold(
        backgroundColor: const Color(0xffFF3D00),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: [
                Icon(
                  Icons.fastfood,
                  color: const Color(0xFFFFF2DF),
                  size: 50,
                ),
                Text(
                  "Thank you for your feedback",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 40,
                    color: const Color(0xFFFFF2DF),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
