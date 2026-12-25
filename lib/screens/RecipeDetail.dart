import 'dart:async';
import 'package:flutter/material.dart';
import 'package:question2/screens/feedback-form.dart';

class Recipedetail extends StatefulWidget {
  final String title;
  final List<String> ingredients;
  final List<String> steps;

  const Recipedetail({
    super.key,
    required this.title,
    required this.ingredients,
    required this.steps,
  });

  @override
  State<Recipedetail> createState() => _RecipedetailState();
}

class _RecipedetailState extends State<Recipedetail> {
  final Color orange = const Color(0xffFF3D00);
  final Color bg = const Color(0xFFFFF2DF);
  final Color brown = const Color(0xff8B5E3C);

  List<bool> checkedSteps = [];
  int seconds = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    checkedSteps = List.generate(widget.steps.length, (_) => false);
  }

  String formatTime(int s) {
    final int m = s ~/ 60;
    final int sec = s % 60;
    return "${m.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}";
  }

  void startTimer() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() => seconds++);
    });
  }

  void resetTimer() {
    timer?.cancel();
    setState(() {
      seconds = 0;
    });
  }

  Widget buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xffE8D5BC),
        borderRadius: BorderRadius.circular(20),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // BACK BUTTON
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Icon(Icons.arrow_back, size: 35, color: orange),
              ),
              const SizedBox(height: 10),

              // HEADER
              Row(
                children: [
                  Icon(Icons.fastfood, size: 40, color: orange),
                  const SizedBox(width: 8),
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

              const SizedBox(height: 25),

              // INGREDIENTS CARD
              Text(
                "Ingredients",
                style: TextStyle(
                    color: orange, fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              buildCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: widget.ingredients.asMap().entries.map((entry) {
                    int idx = entry.key;
                    String ing = entry.value;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Text(
                        "${idx + 1}. $ing",
                        style: const TextStyle(fontSize: 16),
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 25),

              // STEPS CARD
              Text(
                "Steps:",
                style: TextStyle(
                    color: orange, fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              buildCard(
                child: Column(
                  children: List.generate(widget.steps.length, (index) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Checkbox(
                          value: checkedSteps[index],
                          onChanged: (v) {
                            if (index == 0 || checkedSteps[index - 1]) {
                              setState(() => checkedSteps[index] = v!);
                            }
                          },
                          activeColor: orange,
                        ),
                        Expanded(
                          child: Text(
                            "${index + 1}. ${widget.steps[index]}",
                            style: const TextStyle(fontSize: 16),
                            softWrap: true,
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),

              const SizedBox(height: 20),

              // TIMER DISPLAY
              Center(
                child: Text(
                  formatTime(seconds),
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: brown),
                ),
              ),
              const SizedBox(height: 10),

              // START & RESET BUTTONS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: startTimer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: orange,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Text(
                      "Start",
                      style:TextStyle( color: Colors.white)),
                  ),
                  ElevatedButton(
                    onPressed: resetTimer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: orange,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text("Reset",
                     style:TextStyle( color:Colors.white)),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // FEEDBACK BUTTON
              Center(
                child: ElevatedButton(
                  onPressed: () {
                     Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => FeedbackPage()),
                );},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    "Feedback",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
