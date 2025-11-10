import 'package:flutter/material.dart';
import 'package:meals_app/screens/meals_screen.dart.dart';

class OnboardingScreen2 extends StatelessWidget {
  const OnboardingScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
         Navigator.push(context, MaterialPageRoute(builder: (context) => const MealsScreen())); 
        },
        child: Column(
          children: [
            Expanded(
              child: Image.asset(
                "assets/images/Onboarding_03.png",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
