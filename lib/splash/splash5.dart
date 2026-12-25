import 'package:flutter/material.dart';
import '../screens/signupscreen.dart';
class Splash5 extends StatelessWidget {
  const Splash5({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF2DF),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.fastfood, size: 90, color: const Color(0xffFF3D00)),
            const SizedBox(height: 20),
            const Text(
              "WELCOME",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const Text(
              "Flavors Await You",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 30),
            GestureDetector(
             onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SignupScreen()),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                decoration: BoxDecoration(
                  color:const Color(0xffFF3D00),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Text(
                  "GET STARTED",
                  style: TextStyle(color: const Color(0xFFFFF2DF), fontSize: 16),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}


