import 'package:environment/onboarding_screen.dart';
import 'package:flutter/material.dart';

import '../constants.dart';

class splash_screen extends StatelessWidget {
  const splash_screen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => onboarding_screen()));
    });
    return Scaffold(
      backgroundColor: myGreenColor,
      body: Center(
        child: Image.asset(
          "images/shatha_logo.png",
          width: 200,
        ),
      ),
    );
  }
}

//0xff53B175