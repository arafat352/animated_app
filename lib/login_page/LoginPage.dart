import 'dart:ui';
import 'package:flutter/material.dart';

import '../HomePage/HomePage.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black54,
      body: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Container(
            width: 350,
            padding: const EdgeInsets.all(20),

            // 🌫 Glass Effect
            decoration: BoxDecoration(
              color: Colors.black12,
              // color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(30),
            ),

            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  // 🔝 Title
                  const Text(
                    "Sign in",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Access to 240+ hours of content. Learn design and code, by building real apps with Flutter and Swift.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white),
                  ),

                  const SizedBox(height: 20),

                  // 📧 Email Field
                  buildInput(Icons.email, "Email"),

                  const SizedBox(height: 15),

                  // 🔒 Password Field
                  buildInput(Icons.lock, "Password", isPassword: true),

                  const SizedBox(height: 20),

                  // 🔴 Sign In Button
                  GestureDetector(
                    onTap: () {
                     Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage(),));
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.pinkAccent,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.arrow_forward, color: Colors.white),
                          SizedBox(width: 10),
                          Text(
                            "Sign In",
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // OR Divider
                  Row(
                    children: const [
                      Expanded(child: Divider()),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text("OR",style: TextStyle(color: Colors.white),),
                      ),
                      Expanded(child: Divider()),
                    ],
                  ),

                  const SizedBox(height: 15),

                  const Text("Sign up with Email, Apple or Google",style: TextStyle(color: Colors.white),),

                  const SizedBox(height: 20),

                  // 🔘 Social Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      socialIcon(Icons.email, Colors.white, Colors.black),
                      socialIcon(Icons.apple, Colors.black, Colors.white),
                      socialIcon(Icons.g_mobiledata, Colors.white, Colors.red),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ❌ Close Button
                  InkWell(
                    onTap: (){
                      Navigator.pop(context);
                    },
                      child: const CircleAvatar(
                        radius: 18,
                        child: Icon(Icons.close),
                      ),
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // 🔧 Input Field Widget
  Widget buildInput(IconData icon, String hint, {bool isPassword = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.6),
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(
          icon: Icon(icon, color: Colors.pinkAccent),
          hintText: hint,
          border: InputBorder.none,
        ),
      ),
    );
  }

  // 🔧 Social Icon Widget
  Widget socialIcon(IconData icon, Color bg, Color iconColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bg,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: iconColor),
    );
  }
}
