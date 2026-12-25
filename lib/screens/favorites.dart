import 'package:flutter/material.dart';
import 'package:question2/screens/home/homescreen.dart';
import 'package:question2/screens/home/settings.dart';
import 'package:question2/screens/fav_manager.dart';

class Favorites extends StatefulWidget {
  const Favorites({super.key});

  @override
  State<Favorites> createState() => _FavoritesState();
}

class _FavoritesState extends State<Favorites> {
  final Color orange = const Color(0xffFF3D00);
  final Color bg = const Color(0xFFFFF2DF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: Column(
          children: [

            Icon(Icons.fastfood, size: 45, color: orange),
            const SizedBox(height: 10),

            Text(
              "HomeBites",
              style: TextStyle(
                color: orange,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              "Your Favourites are here",
              style: TextStyle(color: orange),
            ),

            const SizedBox(height: 20),

            // 🔸 TOP BUTTONS
            Row(
  children: [
    Expanded(
        child: _buildTopButton(context, "Categories", false, const HomeScreen())),
    const SizedBox(width: 8),
    Expanded(
        child: _buildTopButton(context, "Favorites", true, const Favorites())),
    const SizedBox(width: 8),
    Expanded(
        child: _buildTopButton(context, "Settings", false, const SettingsPage())),
  ],
),

            const SizedBox(height: 25),

            // 🔸 DELETE ALL BUTTON
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: () {
                  if (FavManager().favorites.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("No items to delete!")),
                    );
                    return;
                  }

                  setState(() {
                    FavManager().favorites.clear();
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("All favorites deleted!")),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: orange,
                  foregroundColor: Colors.white,
                ),
                icon: Icon(Icons.delete_forever),
                label: Text("Delete All"),
              ),
            ),

            const SizedBox(height: 10),

            // 🔸 FAVORITE LIST
            Expanded(
              child: ListView.builder(
                itemCount: FavManager().favorites.length,
                itemBuilder: (_, index) {
                  var item = FavManager().favorites[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 18),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(color: Colors.black26, blurRadius: 4)
                      ],
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            item["img"],
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 15),

                        Expanded(
                          child: Text(
                            item["name"],
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: orange,
                            ),
                          ),
                        ),

                        // 🔸 DELETE SINGLE ITEM
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              FavManager().toggleFavorite(context, item);
                            });

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("${item["name"]} deleted!")),
                            );
                          },
                          child: Icon(Icons.delete, color: orange, size: 28),
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔸 top buttons
  Widget _buildTopButton(
      BuildContext context, String text, bool selected, Widget page) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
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
}
