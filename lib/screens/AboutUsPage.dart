import 'package:flutter/material.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    const orange = Color(0xffFF3D00);

    return Scaffold(
      backgroundColor: Color(0xFFFFF2DF),
      appBar: AppBar(
        backgroundColor: Color(0xFFFFF2DF),
        elevation: 0,
        iconTheme: IconThemeData(color: orange),
        title: Text(
          "About Us",
          style: TextStyle(color: orange, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(
                Icons.fastfood,
                size: 80,
                color: orange,
              ),

              const SizedBox(height: 15),

              // APP NAME
              const Text(
                "HomeBites",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xffFF3D00),
                ),
              ),

              const SizedBox(height: 10),

              // TAGLINE
              Text(
                "Fast • Tasty • Homemade",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                ),
              ),

              const SizedBox(height: 25),

              // 📝 ABOUT TEXT
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(color: Colors.black26, blurRadius: 4),
                  ],
                ),
                child: const Text(
                  "HomeBites is a food recipe application designed to make cooking "
                  "easy, enjoyable, and accessible for everyone. Our goal is to "
                  "bring delicious homemade recipes to your fingertips.\n\n"
                  "Whether you love traditional desi food or quick meals, "
                  "HomeBites helps you explore, save your favorite recipes, "
                  "and enjoy cooking at home with confidence.\n\n"
                  "We believe good food brings people together ",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.6,
                    color: Colors.black87,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 👩‍💻 DEVELOPER
              Text(
                "Developed by",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                "Amna Kalsoom & Zaryab Iqbal",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: orange,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
