import 'package:chat_app/Model/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AuthController extends GetxController {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final db = FirebaseFirestore.instance;
  RxBool isLoading = false.obs;

  // LOGIN FUNCTION
  Future<void> login(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      showSnackbar("Login Failed", "Please enter email and password.");
      return;
    }

    isLoading.value = true;
    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);
      Get.offAllNamed("/homePage");
    } on FirebaseAuthException catch (e) {
      showSnackbar("Login Failed", getErrorMessage(e));
    } catch (e) {
      showSnackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // SIGNUP FUNCTION
  Future<void> createUser(String email, String password, String name) async {
    if (email.isEmpty || password.isEmpty) {
      showSnackbar("Signup Failed", "Please fill in all fields.");
      return;
    }

    isLoading.value = true;
    try {
      await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // 👇 CALL initUser here after successful signup
      await initUser(email, name);

      showSuccessDialog();
    } on FirebaseAuthException catch (e) {
      showSnackbar("Signup Failed", getErrorMessage(e));
    } catch (e) {
      showSnackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ERROR HANDLER FUNCTION
  String getErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return "No user found for this email.";
      case 'wrong-password':
        return "Incorrect password.";
      case 'weak-password':
        return "The password is too weak.";
      case 'email-already-in-use':
        return "An account already exists with this email.";
      default:
        return e.message ?? "An unknown error occurred.";
    }
  }

  // SHOW ALERT DIALOG AFTER SUCCESSFUL SIGNUP
  void showSuccessDialog() {
    Get.defaultDialog(
      title: "Account Created! ✔✔🎉",
      middleText: "Your account has been successfully created.",
      confirm: ElevatedButton(
        onPressed: () {
          Get.offAllNamed("/homePage");
        },
        child: Text("OK"),
      ),
    );
  }

  // CUSTOM ERROR MESSAGE WITH BACKGROUND COLOR
  void showSnackbar(String title, String message) {
    Get.snackbar(
      title,
      message,
      backgroundColor: Get.theme.colorScheme.primaryContainer,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP, // Change position to top
      // Center it
      borderRadius: 10,
      duration: Duration(seconds: 3),
    );
  }

  Future<void> logout() async {
    try {
      await auth.signOut();
      Get.offAllNamed("/authPage");
    } catch (e) {
      showSnackbar("Logout Failed", e.toString());
    }
  }

  Future<void> initUser(String email, String name) async {
    var newUser = UserModel(
      email: email,
      name: name,
      id: auth.currentUser!.uid,
    );
    try {
      await db
          .collection("users")
          .doc(auth.currentUser!.uid)
          .set(newUser.toJson());
    } catch (e) {
      showSnackbar("Error", e.toString());
    }
  }
}
