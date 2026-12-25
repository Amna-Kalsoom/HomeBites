import 'package:flutter/material.dart'; 
import 'package:question2/screens/RecipeDetail.dart';
import 'package:question2/screens/fav_manager.dart';
import 'package:question2/screens/feedback-form.dart';

class SpecialDishes extends StatefulWidget {
  const SpecialDishes({super.key});

  @override
  State<SpecialDishes> createState() => _SpecialDishesState();
}

class _SpecialDishesState extends State<SpecialDishes> {
  final Color orange = const Color(0xffFF3D00);
  final Color bg = const Color(0xFFFFF2DF);

  List<Map<String, dynamic>> specialList = [
    {
      "name": "Chicken Handi",
      "img": "assets/chickenhandi.jpg",
      "ingredients": [
        "1 kg chicken",
        "Onions",
        "Tomatoes",
        "Spices",
        "Ghee"
      ],
      "steps": [
        "Heat ghee and fry onions",
        "Add chicken and cook",
        "Add tomatoes and spices",
        "Simmer until chicken tender",
        "Serve hot"
      ]
    },
    {
      "name": "Seekh Kebabs",
      "img": "assets/seekhkabab.jpg",
      "ingredients": [
        "500 gm minced meat",
        "Onions",
        "Spices",
        "Skewers"
      ],
      "steps": [
        "Mix meat with spices",
        "Shape on skewers",
        "Grill or bake until cooked",
        "Serve with chutney"
      ]
    },
    {
      "name": "Chapli Kebab",
      "img": "assets/chaplikabab.jpg",
      "ingredients": [
        "500 gm minced meat",
        "Onions",
        "Tomatoes",
        "Spices",
        "Oil"
      ],
      "steps": [
        "Mix all ingredients",
        "Shape into patties",
        "Fry in oil until cooked",
        "Serve hot with naan"
      ]
    },
    {
      "name": "Gulab Jamun",
      "img": "assets/gulabjaman.jpg",
      "ingredients": [
        "1 cup milk powder",
        "1/4 cup all-purpose flour",
        "1/4 cup ghee",
        "Sugar syrup"
      ],
      "steps": [
        "Mix milk powder, flour, and ghee",
        "Make small balls",
        "Deep fry until golden",
        "Soak in sugar syrup",
        "Serve warm"
      ]
    },
    {
      "name": "Tikka",
      "img": "assets/tikka.jpg",
      "ingredients": [
        "500 gm chicken",
        "Yogurt",
        "Spices",
        "Lemon juice",
        "Oil"
      ],
      "steps": [
        "Marinate chicken with yogurt and spices",
        "Let it rest for 2 hours",
        "Grill or bake until cooked",
        "Serve with salad"
      ]
    },
    {
      "name": "Lasagna",
      "img": "assets/lazaniya.jpg",
      "ingredients": [
        "Lasagna sheets",
        "500 gm minced meat",
        "Tomato sauce",
        "Cheese",
        "Spices"
      ],
      "steps": [
        "Cook minced meat with tomato sauce and spices",
        "Layer lasagna sheets with meat sauce and cheese",
        "Bake until golden",
        "Serve hot"
      ]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔸 BACK BUTTON + TITLE
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Icon(Icons.arrow_back, color: orange, size: 30),
                ),
                const SizedBox(width: 12),
                Icon(Icons.fastfood, size: 40, color: orange),
                const SizedBox(width: 10),
                Text(
                  "HomeBites",
                  style: TextStyle(
                    fontSize: 26,
                    color: orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),
            Center(
              child: Text(
                "“Special flavors for special moments!”",
                style: TextStyle(color: orange, fontSize: 14),
              ),
            ),

            const SizedBox(height: 25),

            // 🔸 LIST OF SPECIAL DISHES
            Expanded(
              child: ListView.builder(
                itemCount: specialList.length,
                itemBuilder: (_, index) {
                  var item = specialList[index];
                  bool isFav = FavManager().isFavorite(item['name']);

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => Recipedetail(
                            title: item["name"],
                            ingredients: item["ingredients"],
                            steps: item["steps"],
                          ),
                        ),
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 18),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black26,
                              blurRadius: 4,
                              spreadRadius: 1),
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
                          GestureDetector(
                            onTap: () {
  FavManager().toggleFavorite(context, item);
  setState(() {});
},
                            child: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              color: orange,
                              size: 28,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            // 🔻 FOOTER
            SizedBox(height: 10),
            Center(
              child: Column(
                children: [
                  Text(
                    "Want new recipes?",
                    style: TextStyle(fontSize: 14),
                  ),
                  SizedBox(height: 4),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const FeedbackPage(),
                        ),
                      );
                    },
                    child: Text(
                      "Click here",
                      style: TextStyle(
                        color: orange,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
