import 'package:flutter/material.dart';
import 'package:question2/screens/thankyouscreen.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

// -------------------- DB HELPER --------------------
class DBHelper {
  static Database? _db;
  static const String DB_NAME = 'feedback.db';
  static const String TABLE = 'feedbacks';

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  initDB() async {
    String path = join(await getDatabasesPath(), DB_NAME);
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $TABLE(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT,
            email TEXT,
            message TEXT
          )
        ''');
      },
    );
  }

  Future<int> insertFeedback(Map<String, dynamic> row) async {
    var database = await db;
    return await database.insert(TABLE, row);
  }

  Future<List<Map<String, dynamic>>> getAllFeedbacks() async {
    var database = await db;
    return await database.query(TABLE);
  }
}

// -------------------- FEEDBACK PAGE --------------------
class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  final Color orange = const Color(0xffFF3D00);
  final Color bg = const Color(0xFFFFF2DF);

  final TextEditingController usernameCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController messageCtrl = TextEditingController();

  DBHelper dbHelper = DBHelper();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Icon(Icons.arrow_back, color: orange, size: 32),
              ),
              const SizedBox(height: 20),
              Center(
                child: Text(
                  "Feedback",
                  style: TextStyle(
                    color: orange,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 35),
              TextField(
                controller: usernameCtrl,
                decoration: InputDecoration(
                  labelText: "Username",
                  labelStyle: TextStyle(color: orange),
                  filled: true,
                  fillColor: bg,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: emailCtrl,
                decoration: InputDecoration(
                  labelText: "Email",
                  labelStyle: TextStyle(color: orange),
                  filled: true,
                  fillColor: bg,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 15),
              // Expanded/ Flexible not needed because SingleChildScrollView handles overflow
              TextField(
                controller: messageCtrl,
                maxLines: null, // allow unlimited lines
                minLines: 5,    // minimum 5 lines height
                keyboardType: TextInputType.multiline,
                decoration: InputDecoration(
                  alignLabelWithHint: true,
                  labelText: "Write your message here...",
                  labelStyle: TextStyle(color: orange),
                  filled: true,
                  fillColor: bg,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 25),
              Center(
                child: ElevatedButton(
                  onPressed: () async {
                    if (usernameCtrl.text.isEmpty ||
                        emailCtrl.text.isEmpty ||
                        messageCtrl.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please fill all fields"),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    } else {
                      // Insert into SQLite
                      await dbHelper.insertFeedback({
                        'username': usernameCtrl.text,
                        'email': emailCtrl.text,
                        'message': messageCtrl.text,
                      });

                      // Clear fields
                      usernameCtrl.clear();
                      emailCtrl.clear();
                      messageCtrl.clear();

                      // Navigate to Thank You screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const Thankyouscreen()),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    "Submit",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
