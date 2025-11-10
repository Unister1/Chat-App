import 'dart:io';

import 'package:chat_app/Model/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final auth = FirebaseAuth.instance;
  final db = FirebaseFirestore.instance;
  final store = FirebaseStorage.instance;

  RxBool isLoading = false.obs;
  Rx<UserModel> currentUser = UserModel().obs;

  RxString tempImagePath = "".obs;

  @override
  void onInit() {
    super.onInit();
    getUserDetails();
  }

  Future<void> getUserDetails() async {
    try {
      final doc = await db.collection("users").doc(auth.currentUser!.uid).get();
      currentUser.value = UserModel.fromJson(doc.data()!);
    } catch (error) {
      print("Error fetching user details: $error");
    }
  }

  Future<void> updateProfile(
    String? imageUrl,
    String? name,
    String? about,
    String? phone,
  ) async {
    isLoading.value = true;
    final path = "files/${imageUrl}";
    final file = File(imageUrl!);
    final ref = store.ref().child(path);
    ref.putFile(file).then((p0) => {print(p0)});
    print(ref);
  }
}
