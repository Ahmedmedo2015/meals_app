import 'package:flutter/material.dart';
import 'package:meals_app/screens/meals_screen.dart.dart';
import 'package:meals_app/screens/onboarding_screen2.dart';

class OnboardingScreen1 extends StatelessWidget {
  const OnboardingScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
     body: GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => OnboardingScreen2()));
      },
       child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image.asset(
            "assets/images/Onboarding_01.png",
            width: 600,
            ),
        ],
       ),
     ), 
    );
  }
}