import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class SplaceController extends GetxController {
  final auth = FirebaseAuth.instance;

  @override
  void onInit() {
    super.onInit();
    handleSplash(); // call async method safely
  }

  void handleSplash() async {
    await Future.delayed(Duration(seconds: 2)); // keep it short for better UX

    if (auth.currentUser == null) {
      Get.offAllNamed("/authPage");
    } else {
      Get.offAllNamed("/homePage");
      print("User: ${auth.currentUser!.email}");
    }
  }
}
