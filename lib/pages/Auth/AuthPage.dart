import 'package:flutter/material.dart';
import 'package:chat_app/pages/welcome/widgets/welcomeheading.dart';
import 'package:chat_app/pages/Auth/widgets/AuthPageBody.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: const Column(
              children: [
                WelcomeHeading(),
                SizedBox(height: 40),
                AuthPagebody(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
