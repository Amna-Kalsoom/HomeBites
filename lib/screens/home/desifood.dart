import 'package:flutter/material.dart';
import 'package:question2/screens/RecipeDetail.dart';
import 'package:question2/screens/fav_manager.dart';
import 'package:question2/screens/feedback-form.dart';

class Desifood extends StatefulWidget {
  const Desifood({super.key});

  @override
  State<Desifood> createState() => _DesifoodState();
}

class _DesifoodState extends State<Desifood> {
  final Color orange = const Color(0xffFF3D00);
  final Color bg = const Color(0xFFFFF2DF);

  List<Map<String, dynamic>> desiList = [
    {
  "name": "Chicken Karahi",
  "img": "assets/karahi.jpg",
  "ingredients": [
    "1 kg Chicken",
    "2 Onions",
    "3 Tomatoes",
    "2 tsp Ginger Garlic Paste",
    "Salt to taste",
    "Oil"
  ],
  "steps": [
    "Heat oil in pan",
    "Add onions and fry till golden",
    "Add ginger garlic paste",
    "Add chicken and cook",
    "Add tomatoes and spices",
    "Cook until chicken is tender"
  ]
},
{
  "name": "Biryani",
  "img": "assets/biriyani.jpg",
  "ingredients": [
    "500 gm rice",
    "500 gm chicken",
    "Onions",
    "Yogurt",
    "Biryani spices",
    "Oil"
  ],
  "steps": [
    "Marinate chicken with spices",
    "Cook rice partially",
    "Fry onions",
    "Layer chicken and rice",
    "Cook on low flame",
    "Serve hot"
  ]
},
{
  "name": "Haleem",
  "img": "assets/haleem.jpg",
  "ingredients": [
    "200 gm wheat",
    "250 gm meat",
    "Onions",
    "Ginger Garlic Paste",
    "Spices",
    "Oil"
  ],
  "steps": [
    "Soak wheat overnight",
    "Cook meat until tender",
    "Blend wheat and meat together",
    "Add spices and simmer",
    "Garnish with fried onions",
    "Serve hot"
  ]
},
{
  "name": "Qorma",
  "img": "assets/qorma.jpg",
  "ingredients": [
    "1 kg meat",
    "Yogurt",
    "Onions",
    "Ginger Garlic Paste",
    "Spices",
    "Oil"
  ],
  "steps": [
    "Heat oil in pan",
    "Fry onions until golden",
    "Add ginger garlic paste",
    "Add meat and cook",
    "Add yogurt and spices",
    "Cook until tender"
  ]
},
{
  "name": "Nihari",
  "img": "assets/nihari.jpg",
  "ingredients": [
    "1 kg beef",
    "Onions",
    "Ginger Garlic Paste",
    "Spices",
    "Oil",
    "Water"
  ],
  "steps": [
    "Heat oil and fry onions",
    "Add ginger garlic paste",
    "Add beef and sear",
    "Add spices and water",
    "Cook on low flame overnight",
    "Serve with naan"
  ]
},
{
  "name": "Pulao",
  "img": "assets/pulao.jpg",
  "ingredients": [
    "500 gm rice",
    "200 gm meat or chicken",
    "Onions",
    "Spices",
    "Oil",
    "Water"
  ],
  "steps": [
    "Heat oil and fry onions",
    "Add meat and cook",
    "Add rice and spices",
    "Add water and cook until done",
    "Garnish with fried onions",
    "Serve hot"
  ]
}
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

            // 🔸 HEADER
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

            SizedBox(height: 10),

            Center(
              child: Text(
                "“Fast, tasty, and ready to make your day!”",
                style: TextStyle(color: orange, fontSize: 14),
              ),
            ),

            SizedBox(height: 25),

            // 🔸 LIST
            Expanded(
              child: ListView.builder(
                itemCount: desiList.length,
                itemBuilder: (_, index) {
                  var item = desiList[index];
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
                        boxShadow: const [
                          BoxShadow(color: Colors.black26, blurRadius: 4),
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
                              isFav
                                  ? Icons.favorite
                                  : Icons.favorite_border,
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
