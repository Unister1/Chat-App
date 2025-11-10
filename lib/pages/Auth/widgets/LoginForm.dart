import 'package:chat_app/Controller/AuthController.dart';
import 'package:chat_app/pages/Auth/widgets/PrimaryButton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController email = TextEditingController();
    TextEditingController password = TextEditingController();
    AuthController authController = Get.put(AuthController());

    Color hintColor = Theme.of(
      context,
    ).colorScheme.primaryContainer.withOpacity(0.9);

    return Column(
      children: [
        SizedBox(height: 20),
        TextField(
          controller: email,
          decoration: InputDecoration(
            hintText: "Email",
            hintStyle: TextStyle(
              color: hintColor,
              fontSize: 19,
              fontWeight: FontWeight.w700,
            ),
            prefixIcon: Icon(Icons.alternate_email_rounded),
          ),
        ),
        SizedBox(height: 30),
        TextField(
          controller: password,
          decoration: InputDecoration(
            hintText: "Password",
            hintStyle: TextStyle(
              color: hintColor,
              fontSize: 19,
              fontWeight: FontWeight.w700,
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
                    ontap: () {
                      authController.login(email.text, password.text);
                    },
                    btnName: "LOGIN",
                    icon: Icons.lock_open_outlined,
                    textColor: Colors.white,
                  ),
        ),
      ],
    );
  }
}
