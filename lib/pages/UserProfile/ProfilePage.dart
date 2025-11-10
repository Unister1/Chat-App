import 'package:chat_app/Controller/AuthController.dart';
import 'package:chat_app/Controller/ProfileController.dart';
import 'package:chat_app/Model/UserModel.dart';
import 'package:chat_app/config/images.dart';
import 'package:chat_app/pages/Home/widget/UserInfo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserProfilePage extends StatelessWidget {
  final UserModel userModel;
  const UserProfilePage({super.key, required this.userModel});

  @override
  Widget build(BuildContext context) {
    AuthController authController = Get.put(AuthController());
    ProfileController profileController = Get.put(ProfileController());

    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed("/updateProfile");
            },
            icon: Icon(Icons.edit),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              LoginUserInfo(
                profileImage: userModel.profileImage ?? AssetsImage.boyPic,
                userName: userModel.name ?? "User",
                userEmail: userModel.email ?? "",
              ),
              Spacer(),
              ElevatedButton.icon(
                onPressed: () {
                  authController.logout();
                },
                icon: Icon(Icons.logout, color: Colors.redAccent, size: 24),
                label: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12.0,
                    horizontal: 8,
                  ),
                  child: Text(
                    "Logout",
                    style: TextStyle(
                      color: Colors.redAccent,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  side: BorderSide(color: Colors.redAccent.withOpacity(0.5)),
                ),
              ),
              SizedBox(height: 20), // pushes it up from the bottom
            ],
          ),
        ),
      ),
    );
  }
}
