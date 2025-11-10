import 'package:chat_app/Model/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class DbController extends GetxController {
  final db = FirebaseFirestore.instance;
  final auth = FirebaseAuth.instance;
  RxBool isLoading = false.obs;
  RxList<UserModel> userList = <UserModel>[].obs;

  void onInit() {
    super.onInit();
    // Fetch the user list when the controller is initialized
    getUserList();
  }

  Future<void> getUserList() async {
    isLoading.value = true;
    try {
      await db
          .collection("users")
          .get()
          .then(
            (value) => {
              userList.value =
                  value.docs.map((e) => UserModel.fromJson(e.data())).toList(),
            },
          );
    } catch (e) {
      print("Error fetching user list: $e");
      // Handle the error as needed, e.g., show a message to the user
    } finally {
      // Ensure that isLoading is set to false regardless of success or failure
      isLoading.value = false;
    }
  }
}
