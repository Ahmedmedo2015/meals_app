import 'package:flutter/material.dart';
import 'package:meals_app/screens/meals_screen.dart.dart';
import 'package:meals_app/screens/onboarding_screen1.dart';

class HomeScreen extends StatelessWidget {
   HomeScreen({super.key});

 final controller =TextEditingController(); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: GestureDetector(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const OnboardingScreen1()));
        },
        child: Column(
          children: [
            Image.asset(
              "assets/images/Splash Page_01.png",
            ),
          ],
        ),
      ),
    );
  }
}