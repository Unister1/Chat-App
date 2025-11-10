import 'package:chat_app/Controller/ContactController.dart';
import 'package:chat_app/Controller/ProfileController.dart';
import 'package:chat_app/config/images.dart';
import 'package:chat_app/pages/Chat/ChatPage.dart' as chat_page;
import 'package:flutter/material.dart';
import 'package:chat_app/pages/Home/widget/ChatTile.dart'; // Remove the alias
import 'package:get/get.dart';

class ChatList extends StatefulWidget {
  const ChatList({super.key});

  @override
  State<ChatList> createState() => _ChatListState();
}

class _ChatListState extends State<ChatList> {
  final ContactController contactController = Get.put(ContactController());

  @override
  void initState() {
    super.initState();
    contactController.getChatRoomList();
    contactController.db.collection("chats").snapshots().listen((_) {
      contactController.getChatRoomList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController = Get.find<ProfileController>();

    return Obx(() {
      final chatRooms = contactController.chatRoomList;

      if (chatRooms.isEmpty) {
        return const Center(child: Text("No chats available"));
      }

      return ListView.builder(
        itemCount: chatRooms.length,
        itemBuilder: (context, index) {
          final room = chatRooms[index];
          final currentUserId = profileController.currentUser.value.id;

          final isSender = room.sender?.id == currentUserId;
          final chatUser = isSender ? room.receiver : room.sender;

          if (chatUser == null) return const SizedBox();

          return InkWell(
            onTap: () {
              Get.to(() => chat_page.Chatpage(userModel: chatUser));
            },
            child: ChatTile(
              // Remove the alias prefix
              imageURL: chatUser.profileImage ?? AssetsImage.boyPic,
              name: chatUser.name ?? "Unknown",
              lastchat: room.lastMessage ?? "No messages yet",
              lasttime: room.lastMessageTimestamp ?? "No time",
            ),
          );
        },
      );
    });
  }
}
