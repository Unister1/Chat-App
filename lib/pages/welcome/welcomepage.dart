import 'package:chat_app/config/images.dart';
import 'package:chat_app/pages/welcome/widgets/WelcomeBody.dart';
import 'package:chat_app/pages/welcome/widgets/welcomefooterbutton.dart';
import 'package:chat_app/pages/welcome/widgets/welcomeheading.dart';
import 'package:flutter/material.dart';
import 'package:slide_to_act/slide_to_act.dart';
import 'package:flutter_svg/svg.dart';

class Welcomepage extends StatelessWidget {
  const Welcomepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              SizedBox(height: 30),
              WelcomeHeading(),
              SizedBox(height: 60),
              WelcomeBody(),
              SizedBox(height: 70),
              WelcomeFooterButton(),
            ],
          ),
        ),
      ),
    );
  }
}
