import 'package:chat_app/Controller/CallController.dart';
import 'package:chat_app/Controller/StatusController.dart'; // import your status controller
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'firebase_options.dart';
import 'package:chat_app/config/PagePath.dart';
import 'package:chat_app/config/themes.dart';
import 'package:chat_app/pages/Auth/AuthPage.dart';
import 'package:chat_app/pages/Home/Homepage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CallController()); // CallController
    Get.put(
      StatusController(),
    ); // Your StatusController to handle online/offline status

    // Listen for call notifications
    final callController = Get.find<CallController>();
    callController.getCallsNotification().listen((callList) async {
      if (callList.isNotEmpty) {
        final callData = callList[0];
        if (callData.type == "audio") {
          await callController.audioCallNotification(callData);
        } else if (callData.type == "video") {
          await callController.videoCallNotification(callData);
        }
        await callController.endCall(callData);
      }
    });

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Connect",
      theme: lighttheme,
      darkTheme: darktheme,
      themeMode: ThemeMode.dark,
      getPages: pagePath,
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({Key? key}) : super(key: key);

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void initState() {
    super.initState();

    _auth.authStateChanges().listen((user) {
      if (user == null) {
        Get.offAll(() => AuthPage());
      } else {
        Get.offAll(() => HomePage());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
