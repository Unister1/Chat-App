import 'package:chat_app/Controller/ChatController.dart';
import 'package:chat_app/Controller/ContactController.dart';
import 'package:chat_app/Controller/ProfileController.dart';
import 'package:chat_app/config/images.dart';
import 'package:chat_app/pages/Chat/ChatPage.dart' as chat_page;
import 'package:chat_app/pages/ContactPage/Widgets/ContactSearch.dart';
import 'package:chat_app/pages/ContactPage/Widgets/NewContactTile.dart';
import 'package:chat_app/pages/Home/widget/ChatTile.dart'; // Remove the alias
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ContactPage extends StatelessWidget {
  ContactPage({super.key});

  final RxBool isSearchEnabled = false.obs;
  final ContactController contactController = Get.put(ContactController());
  final ChatController chatController = Get.put(ChatController());
  final ProfileController profileController = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact'),
        actions: [
          Obx(
            () => IconButton(
              icon: Icon(
                isSearchEnabled.value ? Icons.close : Icons.search,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
              onPressed: () {
                isSearchEnabled.value = !isSearchEnabled.value;
              },
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListView(
          children: [
            Obx(
              () =>
                  isSearchEnabled.value
                      ? const ContactSearch()
                      : const SizedBox(),
            ),
            const SizedBox(height: 5),
            NewContactTile(
              btnName: 'New Contact',
              icon: Icons.person_add,
              onTap: () {},
            ),
            const SizedBox(height: 10),
            NewContactTile(
              btnName: 'New Group',
              icon: Icons.group_add,
              onTap: () {},
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Text(
                  "Contacts on Connect",
                  style: TextStyle(
                    fontSize: 15,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Obx(
              () => Column(
                children:
                    contactController.userList.map((e) {
                      return InkWell(
                        onTap: () {
                          Get.to(() => chat_page.Chatpage(userModel: e));
                        },
                        child: ChatTile(
                          // Remove the alias prefix
                          imageURL: e.profileImage ?? AssetsImage.boyPic,
                          name: e.name ?? "Unknown",
                          lastchat: e.about ?? "Hey There!",
                          lasttime:
                              (e.email ?? "") ==
                                      (profileController
                                              .currentUser
                                              .value
                                              .email ??
                                          "")
                                  ? "You"
                                  : "",
                        ),
                      );
                    }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
