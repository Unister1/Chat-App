import 'package:chat_app/Model/AudioCall.dart';
import 'package:chat_app/Model/UserModel.dart';
import 'package:chat_app/pages/CallPage/AudioCallPage.dart';
import 'package:chat_app/pages/CallPage/VideoCallPage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

class CallController extends GetxController {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;
  final uuid = Uuid();

  @override
  void onInit() {
    super.onInit();
    _clearOldNotifications().then((_) {
      getCallsNotification().listen((List<CallModel> calllist) {
        if (calllist.isNotEmpty) {
          var callData = calllist[0];
          if (callData.type == "audio") {
            audioCallNotification(callData);
          } else if (callData.type == "video") {
            videoCallNotification(callData);
          }
        }
      });
    });
  }

  // Clear all existing call notifications for current user on startup
  Future<void> _clearOldNotifications() async {
    final uid = auth.currentUser?.uid;
    if (uid == null) return;
    try {
      final snapshot =
          await db.collection("notification").doc(uid).collection("call").get();
      for (var doc in snapshot.docs) {
        await doc.reference.delete();
      }
    } catch (e) {
      debugPrint("Error clearing old notifications: $e");
    }
  }

  Future<void> audioCallNotification(CallModel callData) async {
    Get.snackbar(
      duration: Duration(days: 1),
      barBlur: 0,
      backgroundColor: Colors.grey,
      isDismissible: false,
      icon: Icon(Icons.call),
      onTap: (snack) {
        Get.back();
        Get.to(
          AudioCallPage(
            target: UserModel(
              id: callData.callerUid,
              name: callData.callerName,
              profileImage: callData.callerPic,
              email: callData.callerEmail,
            ),
          ),
        );
      },
      callData.callerName ?? "Unknown",
      "Incoming Audio Call",
      mainButton: TextButton(
        onPressed: () {
          Get.back();
          endCall(
            callData,
          ); // End call and clear notification on End Call pressed
        },
        child: Text("End Call"),
      ),
    );
  }

  Future<void> videoCallNotification(CallModel callData) async {
    Get.snackbar(
      duration: Duration(days: 1),
      barBlur: 0,
      backgroundColor: Colors.grey,
      isDismissible: false,
      icon: Icon(Icons.video_call),
      onTap: (snack) {
        Get.back();
        Get.to(
          VideoCallPage(
            target: UserModel(
              id: callData.callerUid,
              name: callData.callerName,
              profileImage: callData.callerPic,
              email: callData.callerEmail,
            ),
          ),
        );
      },
      callData.callerName ?? "Unknown",
      "Incoming Video Call",
      mainButton: TextButton(
        onPressed: () {
          Get.back();
          endCall(
            callData,
          ); // End call and clear notification on End Call pressed
        },
        child: Text("End Call"),
      ),
    );
  }

  Future<void> callAction(
    UserModel receiver,
    UserModel caller,
    String type,
  ) async {
    String id = uuid.v4();
    DateTime timestamp = DateTime.now();
    String nowTime = DateFormat('hh:mm a').format(timestamp);

    var newCall = CallModel(
      id: id,
      callerName: caller.name,
      callerPic: caller.profileImage,
      callerUid: caller.id,
      callerEmail: caller.email,
      receiverName: receiver.name,
      receiverPic: receiver.profileImage,
      receiverUid: receiver.id,
      receiverEmail: receiver.email,
      status: "Dialing",
      type: type,
      time: nowTime,
      timestamp: timestamp.toIso8601String(),
    );

    try {
      // ✅ Add to global call history FIRST
      debugPrint("📞 Writing to call_history: ${newCall.toJson()}");
      await db.collection("call_history").doc(id).set(newCall.toJson());
      debugPrint("✅ Successfully written to call_history");

      // Add to receiver notification
      await db
          .collection("notification")
          .doc(receiver.id)
          .collection("call")
          .doc(id)
          .set(newCall.toJson());

      // Add to caller's calls
      await db
          .collection("users")
          .doc(auth.currentUser!.uid)
          .collection("calls")
          .doc(id)
          .set(newCall.toJson());

      // Add to receiver's calls
      await db
          .collection("users")
          .doc(receiver.id)
          .collection("calls")
          .doc(id)
          .set(newCall.toJson());

      // End call automatically after 20 seconds
      Future.delayed(Duration(seconds: 20), () {
        endCall(newCall);
      });
    } catch (e) {
      debugPrint("Error in callAction: $e");
    }
  }

  // Add this new method in CallController class
  Stream<List<CallModel>> getGlobalCallHistory() {
    return db
        .collection("call_history")
        .orderBy("timestamp", descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => CallModel.fromJson(doc.data()))
                  .toList(),
        );
  }

  Stream<List<CallModel>> getCallsNotification() {
    final uid = auth.currentUser?.uid;
    if (uid == null) {
      return Stream.value([]);
    }
    return db
        .collection("notification")
        .doc(uid)
        .collection("call")
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => CallModel.fromJson(doc.data()))
                  .toList(),
        );
  }

  Stream<List<CallModel>> getCalls() {
    final uid = auth.currentUser?.uid;
    if (uid == null) {
      return Stream.value([]);
    }
    return db
        .collection("users")
        .doc(uid)
        .collection("calls")
        .orderBy("timestamp", descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => CallModel.fromJson(doc.data()))
              .toList();
        });
  }

  Future<void> endCall(CallModel call) async {
    try {
      await db
          .collection("notification")
          .doc(call.receiverUid)
          .collection("call")
          .doc(call.id)
          .delete();

      await db
          .collection("notification")
          .doc(call.callerUid)
          .collection("call")
          .doc(call.id)
          .delete();

      await db
          .collection("users")
          .doc(call.receiverUid)
          .collection("calls")
          .doc(call.id)
          .update({"status": "Ended"});

      await db
          .collection("users")
          .doc(call.callerUid)
          .collection("calls")
          .doc(call.id)
          .update({"status": "Ended"});

      // ✅ Update in call_history as well
      await db.collection("call_history").doc(call.id).update({
        "status": "Ended",
      });
    } catch (e) {
      debugPrint("Error in endCall: $e");
    }
  }
}
