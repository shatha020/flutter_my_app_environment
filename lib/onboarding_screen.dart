import 'package:flutter/material.dart';
import 'package:environment/s_home_screen.dart';

import '../constants.dart';

class onboarding_screen extends StatefulWidget {
  const onboarding_screen({super.key});

  @override
  State<onboarding_screen> createState() => _onboarding_screen();
}

class _onboarding_screen extends State<onboarding_screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage("images/a (2).jpg"), fit: BoxFit.cover)),
        child: Padding(
          padding: const EdgeInsets.all(100.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Image.asset(
                "images/shatha_logo.png",
                color: Color.fromARGB(243, 30, 96, 84),
              ),
              Text(
                "مرحبا",
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: const Color.fromARGB(255, 193, 184, 23),
                    fontSize: 48,
                    fontWeight: FontWeight.w600),
              ),
              Text(
                "كن جزءًا من التغيير \n استكشف أفكار مبتكرة للحفاظ على بيئتنا", //\n to have another line below
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color.fromARGB(255, 7, 70, 2),
                  fontSize: 16,
                ),
              ),
              SizedBox(
                height: 15,
              ),
              Container(
                width: 353,
                height: 50,
                child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: myGreenColor),
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => SHomeScreen()));
                    },
                    child: Text(
                      "Get Started",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600),
                    )),
              ),
              SizedBox(
                height: 30,
              )
            ],
          ),
        ),
      ),
    );
  }
}
