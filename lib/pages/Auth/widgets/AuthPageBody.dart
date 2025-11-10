import 'package:chat_app/pages/Auth/widgets/LoginForm.dart';
import 'package:flutter/material.dart';
import 'package:chat_app/pages/Auth/widgets/SignupForm.dart';
import 'package:get/get.dart';

class AuthPagebody extends StatelessWidget {
  const AuthPagebody({super.key});

  @override
  Widget build(BuildContext context) {
    RxBool isLogin = true.obs;
    return Container(
      padding: EdgeInsets.all(20),
      //height: 400,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Theme.of(context).colorScheme.primaryContainer,
      ),
      child: Column(
        children: [
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InkWell(
                  onTap: () {
                    isLogin.value = true;
                  },
                  child: Container(
                    //width: MediaQuery.sizeOf(context).width / 2.7,
                    child: Column(
                      children: [
                        Text(
                          "Login",
                          style:
                              isLogin.value
                                  ? Theme.of(context).textTheme.bodyLarge
                                  : Theme.of(context).textTheme.labelLarge,
                        ),
                        SizedBox(height: 6), // Space between text & underline
                        AnimatedContainer(
                          duration: Duration(milliseconds: 150),
                          width: isLogin.value ? 120 : 0,
                          height: 5,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    isLogin.value = false;
                  },
                  child: Container(
                    // width: MediaQuery.sizeOf(context).width / 2.7,
                    child: Column(
                      children: [
                        Text(
                          "Sign Up",
                          style:
                              isLogin.value
                                  ? Theme.of(context).textTheme.bodyLarge
                                  : Theme.of(context).textTheme.bodyLarge,
                        ),
                        SizedBox(height: 6), // Space between text & underline
                        AnimatedContainer(
                          duration: Duration(milliseconds: 150),
                          width: isLogin.value ? 0 : 120,
                          height: 5,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 12), // ✅ Added spacing between underlines
          Obx(() => isLogin.value ? const LoginForm() : const SignupForm()),
        ],
      ),
    );
  }
}
