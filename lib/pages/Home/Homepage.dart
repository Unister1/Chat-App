import 'package:chat_app/Controller/ContactController.dart';
import 'package:chat_app/Controller/ImagePicker.dart';
import 'package:chat_app/Controller/StatusController.dart';
import 'package:chat_app/config/strings.dart';
import 'package:chat_app/pages/CallHistory/CallHistory.dart';
import 'package:chat_app/pages/Home/widget/ChatsList.dart';
import 'package:chat_app/pages/Home/widget/TabBar.dart';
import 'package:chat_app/pages/ProfilePage/ProfilePage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../Controller/ProfileController.dart';
// <-- Make sure to import this

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    TabController tabController = TabController(length: 3, vsync: this);
    ProfileController profileController = Get.put(ProfileController());
    ContactController contactController = Get.put(ContactController());
    ImagePickerController imagePickerController = Get.put(
      ImagePickerController(),
    );
    StatusController statusController = Get.put(StatusController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        title: Padding(
          padding: const EdgeInsets.only(left: 1, right: 10, top: 4),
          child: Text(
            AppString.appName,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        leading: Padding(
          padding: const EdgeInsets.only(left: 5, bottom: 1),
          child: SvgPicture.asset("assets/icons/mainicon.svg", width: 10),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Get.to(ProfilePage());
            },
            icon: Icon(Icons.more_vert),
          ),
          IconButton(
            onPressed: () {
              contactController.getChatRoomList();
            },
            icon: Icon(Icons.search),
          ),
        ],
        bottom: myTabBar(tabController, context),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed("/contactPage");
        },
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: Icon(Icons.message_rounded, color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: TabBarView(
          controller: tabController,
          children: [
            ChatList(), // Chats tab
            ListView(children: [ListTile(title: Text("Groups"))]), // Groups tab
            CallHistory(), // Calls tab with full CallHistory page
          ],
        ),
      ),
    );
  }
}
