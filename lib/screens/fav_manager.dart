import 'package:flutter/material.dart';
class FavManager {
  // --- SINGLETON ---
  static final FavManager _instance = FavManager._internal();
  factory FavManager() => _instance;
  FavManager._internal();

  // --- FAVORITES LIST ---
  final List<Map<String, dynamic>> favorites = [];

  // --- TOGGLE FAVORITE WITH NOTIFICATION ---
  void toggleFavorite(BuildContext context, Map<String, dynamic> item) {
    bool exists = favorites.any((fav) => fav["name"] == item["name"]);

    if (exists) {
      favorites.removeWhere((fav) => fav["name"] == item["name"]);

      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("${item['name']} removed from favorites",style: TextStyle(color: Colors.white),),
          duration: Duration(seconds: 1),
          backgroundColor: Colors.redAccent,
        ),
      );
    } else {
      favorites.add(item);

      // 🔔 ADD message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("${item['name']} added to favorites",style: TextStyle(color: Colors.white)),
          duration: Duration(seconds: 1),
          backgroundColor: Colors.deepOrange,
        ),
      );
    }
  }

  // --- CHECK FAVORITE ---
  bool isFavorite(String name) {
    return favorites.any((fav) => fav["name"] == name);
  }
}
