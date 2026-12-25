import 'package:flutter/material.dart'; 
import 'package:question2/screens/RecipeDetail.dart';
import 'package:question2/screens/fav_manager.dart';
import 'package:question2/screens/feedback-form.dart';

class Desserts extends StatefulWidget {
  const Desserts({super.key});

  @override
  State<Desserts> createState() => _DessertsState();
}

class _DessertsState extends State<Desserts> {
  final Color orange = const Color(0xffFF3D00);
  final Color bg = const Color(0xFFFFF2DF);

  List<Map<String, dynamic>> dessertList = [
    {
      "name": "Cake",
      "img": "assets/cake.jpg",
      "ingredients": ["Flour", "Sugar", "Eggs", "Butter", "Baking powder"],
      "steps": [
        "Preheat oven",
        "Mix ingredients",
        "Pour into pan",
        "Bake until golden",
        "Serve sliced"
      ]
    },
    {
      "name": "Cupcake",
      "img": "assets/cupcake.jpg",
      "ingredients": ["Flour", "Sugar", "Eggs", "Butter", "Vanilla"],
      "steps": [
        "Preheat oven",
        "Mix ingredients",
        "Pour into cupcake molds",
        "Bake until cooked",
        "Decorate and serve"
      ]
    },
    {
      "name": "Trifle",
      "img": "assets/trifle.jpg",
      "ingredients": ["Sponge cake", "Custard", "Fruits", "Whipped cream"],
      "steps": [
        "Layer cake in bowl",
        "Add custard and fruits",
        "Top with whipped cream",
        "Chill before serving"
      ]
    },
    {
      "name": "Shake",
      "img": "assets/shake.jpg",
      "ingredients": ["Milk", "Ice cream", "Chocolate syrup", "Sugar"],
      "steps": [
        "Add ingredients to blender",
        "Blend until smooth",
        "Pour into glass",
        "Serve cold"
      ]
    },
    {
      "name": "Doughnut",
      "img": "assets/doughunt.jpg",
      "ingredients": ["Flour", "Sugar", "Yeast", "Eggs", "Oil"],
      "steps": [
        "Prepare dough",
        "Shape doughnuts",
        "Fry until golden",
        "Coat with sugar",
        "Serve warm"
      ]
    },
    {
      "name": "Cheesecake",
      "img": "assets/chessecake.jpg",
      "ingredients": ["Cream cheese", "Sugar", "Eggs", "Graham crackers", "Butter"],
      "steps": [
        "Prepare crust",
        "Mix cream cheese with sugar and eggs",
        "Pour over crust",
        "Bake until set",
        "Chill and serve"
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
                "“Sweet treats for every mood!”",
                style: TextStyle(color: orange, fontSize: 14),
              ),
            ),

            const SizedBox(height: 25),

            // 🔸 LIST OF DESSERTS
            Expanded(
              child: ListView.builder(
                itemCount: dessertList.length,
                itemBuilder: (_, index) {
                  var item = dessertList[index];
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
