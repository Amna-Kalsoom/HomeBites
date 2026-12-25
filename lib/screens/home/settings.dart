import 'package:flutter/material.dart';
import 'package:question2/screens/AboutUsPage.dart';
import 'package:question2/screens/favorites.dart';
import 'package:question2/screens/home/homescreen.dart';
import 'package:question2/screens/userprofile.dart';
import '../../main.dart';
import '../loginscreen.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late int selectedFont; // 0=S, 1=M, 2=L

  @override
  void initState() {
    super.initState();
    if (fontScale.value == 0.85) {
      selectedFont = 0;
    } else if (fontScale.value == 1.0) {
      selectedFont = 1;
    } else {
      selectedFont = 2;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFF3E0),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Icon(
                Icons.fastfood,
                size: 60,
                color: Colors.deepOrange,
              ),
              const SizedBox(height: 10),
              const Text(
                "HomeBites Settings",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),
              const SizedBox(height: 25),

              // ===== TOP BUTTONS =====
              Row(
                children: [
                  Expanded(
                      child: _buildTopButton(context, "Categories", false,
                          const HomeScreen())),
                  const SizedBox(width: 8),
                  Expanded(
                      child: _buildTopButton(
                          context, "Favorites", false, const Favorites())),
                  const SizedBox(width: 8),
                  Expanded(
                      child: _buildTopButton(
                          context, "Settings", true, const SettingsPage())),
                ],
              ),
              const SizedBox(height: 30),

              // ===== FONT CONTROL =====
              _card(
                title: "Font Control",
                child: Column(
                  children: [
                    Slider(
                      value: selectedFont.toDouble(),
                      min: 0,
                      max: 2,
                      divisions: 2,
                      onChanged: (v) {
                        setState(() {
                          selectedFont = v.toInt();
                          if (selectedFont == 0) fontScale.value = 0.85;
                          if (selectedFont == 1) fontScale.value = 1.0;
                          if (selectedFont == 2) fontScale.value = 1.2;
                        });
                      },
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("S"),
                        Text("M"),
                        Text("L"),
                      ],
                    ),
                  ],
                ),
              ),

              // ===== USER PROFILE =====
              _tile(
                title: "User Profile",
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const UserProfileScreen()));
                },
              ),

              // ===== ABOUT US =====
              _tile(
                title: "About Us",
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const AboutUsPage()));
                },
              ),

              // ===== LOG OUT =====
              _tile(
                title: "Log Out",
                trailing: const Icon(Icons.logout),
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => LoginScreen()),
                      (route) => false);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  Widget _tile({required String title, Widget? trailing, VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 3)],
      ),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }
}

Widget _buildTopButton(
    BuildContext context, String text, bool selected, Widget page) {
  return GestureDetector(
    onTap: () {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => page));
    },
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? const Color(0xffFF3D00) : const Color(0xFFFFF2DF),
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: selected ? const Color(0xFFFFF2DF) : const Color(0xffFF3D00),
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}
