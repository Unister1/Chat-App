import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class StatusController extends GetxController with WidgetsBindingObserver {
  final db = FirebaseFirestore.instance;
  final auth = FirebaseAuth.instance;
  @override
  void onInit() async {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    await db.collection("users").doc(auth.currentUser!.uid).update({
      "status": "Online",
    });
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    //print("App lifecycle state changed: $state");
    if (state == AppLifecycleState.inactive) {
      print("Offline");
      await db.collection("users").doc(auth.currentUser!.uid).update({
        "status": "Offline",
        "lastSeen": DateTime.now(),
      });
    } else if (state == AppLifecycleState.resumed) {
      print("Online");
      await db.collection("users").doc(auth.currentUser!.uid).update({
        "status": "Online",
        "lastSeen": DateTime.now(),
      });
      // You can add logic here to refresh the status or perform any action when the app comes back online.
    }
  }
}
