import 'package:get/get.dart';
import 'package:chat_app/pages/welcome/welcomepage.dart';
import 'package:chat_app/pages/Auth/AuthPage.dart';
import 'package:chat_app/pages/Home/Homepage.dart';
import 'package:chat_app/pages/Chat/ChatPage.dart';
import 'package:chat_app/pages/ContactPage/ContactPage.dart';
import 'package:chat_app/pages/UserProfile/ProfilePage.dart';
import 'package:chat_app/pages/UserProfile/UpdateProfile.dart';

var pagePath = [
  GetPage(
    name: "/welcome",
    page: () => Welcomepage(),
    transition: Transition.fade,
  ),
  GetPage(
    name: "/authPage",
    page: () => AuthPage(),
    transition: Transition.rightToLeft,
  ),
  GetPage(
    name: "/homePage",
    page: () => HomePage(),
    transition: Transition.rightToLeft,
  ),
  // GetPage(
  //   name: "/chatPage",
  //   page: () => Chatpage(),
  //   transition: Transition.rightToLeft,
  // ),
  GetPage(
    name: "/contactPage",
    page: () => ContactPage(),
    transition: Transition.rightToLeft,
  ),
  // GetPage(
  //   name: "/profilePage",
  //   page: () => UserProfilePage(),
  //   transition: Transition.rightToLeft,
  // ),
  // GetPage(
  //   name: "/updateProfile",
  //   page: () => UserUpdateprofile(),
  //   transition: Transition.rightToLeft,
  // ),
];
