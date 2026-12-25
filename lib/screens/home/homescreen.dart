import 'package:flutter/material.dart';
import '../favorites.dart';
import '../home/settings.dart';
import '../home/desifood.dart';
import '../home/fastfood.dart';
import '../home/desserts.dart';
import '../home/special.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF2DF),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Row(
                children: [
                  Icon(Icons.fastfood, size: 45, color: const Color(0xffFF3D00)),
                  const SizedBox(width: 10),
                  Text(
                    "HomeBites",
                    style: TextStyle(
                      fontSize: 30,
                      color: const Color(0xffFF3D00),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // ------------------ TOP BUTTONS -------------------
              Row(
  children: [
    Expanded(
        child: _buildTopButton(context, "Categories", true, const HomeScreen())),
    const SizedBox(width: 8),
    Expanded(
        child: _buildTopButton(context, "Favorites", false, const Favorites())),
    const SizedBox(width: 8),
    Expanded(
        child: _buildTopButton(context, "Settings", false, const SettingsPage())),
  ],
),


              const SizedBox(height: 30),

              Center(
                child: Text(
                  "What's new Here !",
                  style: TextStyle(
                    fontSize: 22,
                    color: const Color(0xffFF3D00),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              _buildCategoryTitle("Desi Food"),
              _buildImageBox(context, 'assets/dessi.jpg', const Desifood()),
              const SizedBox(height: 30),

              _buildCategoryTitle("Fast Food"),
              _buildImageBox(context, 'assets/fastfood.jpeg', const FastFood()),
              const SizedBox(height: 30),

              _buildCategoryTitle("Desserts"),
              _buildImageBox(context, 'assets/desserts.jpeg', const Desserts()),
              const SizedBox(height: 30),

              _buildCategoryTitle("Special"),
              _buildImageBox(context, 'assets/spectial.png', const SpecialDishes()),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // -----------------------------------------------------
  // CATEGORY TITLE WIDGET
  // -----------------------------------------------------
  Widget _buildCategoryTitle(String title) {
    return Center(
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Color(0xffFF3D00),
        ),
      ),
    );
  }

  // -----------------------------------------------------
  // IMAGE CARD BOX
  // -----------------------------------------------------
  Widget _buildImageBox(BuildContext context, String path, Widget page) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Container(
        height: 220,
        margin: const EdgeInsets.only(top: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Image.asset(path, fit: BoxFit.cover),
        ),
      ),
    );
  }

  // -----------------------------------------------------
  // TOP BUTTON WIDGET
  // -----------------------------------------------------
  Widget _buildTopButton(
      BuildContext context, String text, bool selected, Widget page) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xffFF3D00)   // 🔥 Selected = ORANGE
              : const Color(0xFFFFF2DF),  // Not selected = Light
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
}
