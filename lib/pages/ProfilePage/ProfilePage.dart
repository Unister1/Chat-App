import 'dart:io';
import 'package:chat_app/Controller/AuthController.dart';
import 'package:chat_app/Controller/ImagePicker.dart';
import 'package:chat_app/Controller/ProfileController.dart';
import 'package:chat_app/pages/Auth/widgets/PrimaryButton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    RxBool isedit = false.obs;
    ProfileController profileController = Get.put(ProfileController());
    ImagePickerController imagePickerController = Get.put(
      ImagePickerController(),
    );

    TextEditingController name = TextEditingController(
      text: profileController.currentUser.value.name,
    );
    TextEditingController email = TextEditingController(
      text: profileController.currentUser.value.email,
    );
    TextEditingController about = TextEditingController(
      text: profileController.currentUser.value.about,
    );
    TextEditingController phone = TextEditingController(
      text: profileController.currentUser.value.phone,
    );

    AuthController authController = Get.put(AuthController());

    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              authController.logout();
              // Add your logout logic here
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Theme.of(context).colorScheme.primaryContainer,
                  ),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Obx(() {
                            String profileUrl =
                                profileController
                                    .currentUser
                                    .value
                                    .profileImage ??
                                "";
                            String tempPath =
                                profileController.tempImagePath.value;
                            return CircleAvatar(
                              radius: 80,
                              backgroundColor:
                                  Theme.of(
                                    context,
                                  ).colorScheme.onPrimaryContainer,
                              backgroundImage:
                                  tempPath.isNotEmpty
                                      ? FileImage(File(tempPath))
                                      : (profileUrl.isNotEmpty
                                              ? NetworkImage(profileUrl)
                                              : null)
                                          as ImageProvider<Object>?,
                              child:
                                  (profileUrl.isEmpty && tempPath.isEmpty)
                                      ? Icon(
                                        Icons.person,
                                        size: 50,
                                        color: Colors.white,
                                      )
                                      : null,
                            );
                          }),
                          Obx(
                            () =>
                                isedit.value
                                    ? Positioned(
                                      bottom: 5,
                                      right: 5,
                                      child: GestureDetector(
                                        onTap: () async {
                                          String? pickedImage =
                                              await imagePickerController
                                                  .pickImage();

                                          if (pickedImage != null) {
                                            profileController
                                                .tempImagePath
                                                .value = pickedImage;
                                          }
                                        },
                                        child: Container(
                                          padding: EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.blue,
                                          ),
                                          child: Icon(
                                            Icons.camera_alt,
                                            color: Colors.white,
                                            size: 20,
                                          ),
                                        ),
                                      ),
                                    )
                                    : SizedBox.shrink(),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Obx(
                        () => TextField(
                          controller: name,
                          enabled: isedit.value,
                          decoration: InputDecoration(
                            labelText: "Name",
                            filled: isedit.value,
                            prefixIcon: Icon(Icons.person),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Obx(
                        () => TextField(
                          controller: about,
                          enabled: isedit.value,
                          maxLines: isedit.value ? null : 2,
                          decoration: InputDecoration(
                            labelText: "About",
                            filled: isedit.value,
                            prefixIcon: Icon(Icons.info),
                          ),
                          style: TextStyle(
                            overflow: TextOverflow.ellipsis,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      TextField(
                        controller: email,
                        enabled: isedit.value,
                        decoration: InputDecoration(
                          labelText: "Email",
                          filled: isedit.value,
                          prefixIcon: Icon(Icons.alternate_email),
                        ),
                      ),
                      SizedBox(height: 10),
                      Obx(
                        () => TextField(
                          controller: phone,
                          enabled: isedit.value,
                          decoration: InputDecoration(
                            labelText: "Phone",
                            filled: isedit.value,
                            prefixIcon: Icon(Icons.phone),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Obx(
                            () =>
                                isedit.value
                                    ? PrimaryButton(
                                      btnName: "Save",
                                      icon: Icons.save,
                                      ontap: () {
                                        isedit.value = false;
                                        // Here you can call a method to upload profile image if needed
                                      },
                                    )
                                    : PrimaryButton(
                                      btnName: "Edit",
                                      icon: Icons.edit,
                                      ontap: () {
                                        isedit.value = true;
                                      },
                                    ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
