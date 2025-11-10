import 'package:chat_app/Controller/AuthController.dart';
import 'package:chat_app/pages/Auth/widgets/PrimaryButton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupForm extends StatelessWidget {
  const SignupForm({super.key});

  @override
  Widget build(BuildContext context) {
    AuthController authController = Get.put(AuthController());
    TextEditingController name = TextEditingController();
    TextEditingController age = TextEditingController();
    TextEditingController email = TextEditingController();
    TextEditingController password = TextEditingController();

    Color hintColor = Theme.of(
      context,
    ).colorScheme.primaryContainer.withOpacity(0.9);

    return Column(
      children: [
        SizedBox(height: 20),
        TextField(
          controller: name,
          decoration: InputDecoration(
            hintText: "Full Name",
            hintStyle: TextStyle(
              color: hintColor,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            prefixIcon: Icon(Icons.person),
          ),
        ),
        SizedBox(height: 20),
        TextField(
          controller: age,
          decoration: InputDecoration(
            hintText: "Age",
            hintStyle: TextStyle(
              color: hintColor,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            prefixIcon: Icon(Icons.numbers),
          ),
        ),
        SizedBox(height: 20),
        TextField(
          controller: email,
          decoration: InputDecoration(
            hintText: "Email",
            hintStyle: TextStyle(
              color: hintColor,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            prefixIcon: Icon(Icons.alternate_email_outlined),
          ),
        ),
        SizedBox(height: 20),
        TextField(
          controller: password,
          decoration: InputDecoration(
            hintText: "Password",
            hintStyle: TextStyle(
              color: hintColor,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            prefixIcon: Icon(Icons.lock),
          ),
          obscureText: true,
        ),
        SizedBox(height: 50),
        Obx(
          () =>
              authController.isLoading.value
                  ? CircularProgressIndicator()
                  : PrimaryButton(
                    btnName: "SIGN UP",
                    icon: Icons.lock_open_outlined,
                    ontap: () {
                      authController.createUser(
                        email.text,
                        password.text,
                        name.text,
                      );
                    },
                    textColor: Colors.white,
                  ),
        ),
      ],
    );
  }
}
