import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController currentPasswordController = TextEditingController();

  final user = FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    super.initState();
    if (user != null) {
      usernameController.text = user!.displayName ?? '';
    }
  }

  Future<void> _reauthenticate(String currentPassword) async {
    final cred = EmailAuthProvider.credential(
      email: user!.email!,
      password: currentPassword,
    );
    await user!.reauthenticateWithCredential(cred);
  }

  @override
  Widget build(BuildContext context) {
    const Color orange = Color(0xffFF3D00);
    const Color bg = Color(0xFFFFF2DF);

    return Scaffold(
      backgroundColor: bg,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: orange),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              const SizedBox(height: 20),
              Icon(Icons.fastfood, size: 60, color: orange),
              const SizedBox(height: 10),
              Text(
                "UPDATE PROFILE",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: orange,
                ),
              ),
              const SizedBox(height: 40),
              
              // Username field
              _inputField(Icons.person, "New Username", usernameController),
              const SizedBox(height: 20),
              
              // New password field
              _inputField(Icons.lock, "New Password", passwordController, obscureText: true),
              const SizedBox(height: 20),
              
              // Current password field (needed to change password)
              _inputField(Icons.lock, "Current Password", currentPasswordController, obscureText: true),
              const SizedBox(height: 30),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: orange,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 50, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () async {
                  if (user != null) {
                    try {
                      // Reauthenticate if password is changing
                      if (passwordController.text.trim().isNotEmpty) {
                        if (currentPasswordController.text.trim().isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text(
                                    "Please enter your current password to update password.")),
                          );
                          return;
                        }
                        await _reauthenticate(currentPasswordController.text.trim());
                      }

                      // Update username in Firestore & displayName
                      if (usernameController.text.trim().isNotEmpty) {
                        await FirebaseFirestore.instance
                            .collection('users')
                            .doc(user!.uid)
                            .update({
                          'username': usernameController.text.trim(),
                        });

                        await user!.updateDisplayName(usernameController.text.trim());
                      }

                      // Update password in Firebase Auth
                      if (passwordController.text.trim().isNotEmpty) {
                        await user!.updatePassword(passwordController.text.trim());
                      }

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text("Profile updated successfully!")),
                      );

                      Navigator.pop(context);
                    } on FirebaseAuthException catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Error: ${e.message}")),
                      );
                    }
                  }
                },
                child: const Text(
                  "Confirm",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _inputField(
      IconData icon, String hint, TextEditingController controller,
      {bool obscureText = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 3),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(
          icon: Icon(icon),
          hintText: hint,
          border: InputBorder.none,
        ),
      ),
    );
  }
}
