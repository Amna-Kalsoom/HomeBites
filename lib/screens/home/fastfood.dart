import 'package:flutter/material.dart';
import 'package:question2/screens/RecipeDetail.dart';
import 'package:question2/screens/fav_manager.dart';
import 'package:question2/screens/feedback-form.dart';

class FastFood extends StatefulWidget {
  const FastFood({super.key});

  @override
  State<FastFood> createState() => _FastFoodState();
}

class _FastFoodState extends State<FastFood> {
  final Color orange = const Color(0xffFF3D00);
  final Color bg = const Color(0xFFFFF2DF);

  List<Map<String, dynamic>> fastFoodList = [
    {
      "name": "Burger",
      "img": "assets/burger.jpg",
      "ingredients": [
        "2 buns",
        "200 gm beef patty",
        "Lettuce",
        "Tomato slices",
        "Cheese slice",
        "Ketchup & mayonnaise"
      ],
      "steps": [
        "Cook beef patty on grill",
        "Toast buns lightly",
        "Place lettuce and tomato on bottom bun",
        "Add beef patty and cheese",
        "Spread ketchup and mayonnaise",
        "Cover with top bun and serve"
      ]
    },
    {
      "name": "Pizza",
      "img": "assets/pizza.jpg",
      "ingredients": [
        "1 pizza base",
        "Tomato sauce",
        "Mozzarella cheese",
        "Bell peppers",
        "Olives",
        "Pepperoni or toppings of choice"
      ],
      "steps": [
        "Preheat oven to 220°C",
        "Spread tomato sauce on base",
        "Add toppings and cheese",
        "Bake for 12-15 minutes",
        "Slice pizza",
        "Serve hot"
      ]
    },
    {
      "name": "Sandwiches",
      "img": "assets/sandwiches.jpg",
      "ingredients": [
        "2 slices of bread",
        "Lettuce",
        "Tomato",
        "Cheese slice",
        "Ham or chicken",
        "Butter or mayonnaise"
      ],
      "steps": [
        "Spread butter/mayonnaise on bread",
        "Layer lettuce, tomato, and cheese",
        "Add ham or chicken",
        "Cover with second slice",
        "Cut sandwich diagonally",
        "Serve fresh"
      ]
    },
    {
      "name": "Nuggets",
      "img": "assets/nuggets.jpg",
      "ingredients": [
        "500 gm chicken breast",
        "Flour",
        "Eggs",
        "Breadcrumbs",
        "Salt & pepper",
        "Oil for frying"
      ],
      "steps": [
        "Cut chicken into bite-sized pieces",
        "Coat with flour, egg, and breadcrumbs",
        "Heat oil in pan",
        "Fry chicken nuggets until golden",
        "Drain excess oil",
        "Serve with sauce"
      ]
    },
    {
      "name": "Pasta",
      "img": "assets/pasta.jpg",
      "ingredients": [
        "200 gm pasta",
        "Tomato sauce",
        "Garlic",
        "Olive oil",
        "Cheese",
        "Salt & pepper"
      ],
      "steps": [
        "Boil pasta until al dente",
        "Heat olive oil and garlic",
        "Add tomato sauce",
        "Mix pasta with sauce",
        "Sprinkle cheese on top",
        "Serve hot"
      ]
    },
    {
      "name": "Fried Chicken",
      "img": "assets/chickenpiece.jpg",
      "ingredients": [
        "1 kg chicken pieces",
        "Flour",
        "Eggs",
        "Spices",
        "Salt",
        "Oil for frying"
      ],
      "steps": [
        "Marinate chicken with spices",
        "Coat with flour and egg mixture",
        "Heat oil in pan",
        "Fry chicken until golden brown",
        "Drain excess oil",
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
            // BACK BUTTON + TITLE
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
                "“Fast, tasty, and ready to make your day!”",
                style: TextStyle(color: orange, fontSize: 14),
              ),
            ),
            const SizedBox(height: 25),

            // LIST
            Expanded(
              child: ListView.builder(
                itemCount: fastFoodList.length,
                itemBuilder: (_, index) {
                  var item = fastFoodList[index];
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
