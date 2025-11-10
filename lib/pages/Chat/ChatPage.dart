import 'package:chat_app/Controller/CallController.dart';
import 'package:chat_app/Controller/ChatController.dart';
import 'package:chat_app/Controller/ProfileController.dart';
import 'package:chat_app/Model/ChatModel.dart';
import 'package:chat_app/Model/UserModel.dart';
import 'package:chat_app/pages/CallPage/AudioCallPage.dart';
import 'package:chat_app/pages/CallPage/VideoCallPage.dart';
import 'package:chat_app/pages/Chat/widgets/ChatBubble.dart';
import 'package:chat_app/pages/UserProfile/ProfilePage.dart';
import 'package:flutter/material.dart';
import 'package:chat_app/config/images.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class Chatpage extends StatefulWidget {
  final UserModel userModel;

  const Chatpage({super.key, required this.userModel});

  @override
  State<Chatpage> createState() => _ChatpageState();
}

class _ChatpageState extends State<Chatpage> {
  final TextEditingController messageController = TextEditingController();
  bool isTyping = false;

  void _onTextChanged(String text) {
    setState(() {
      isTyping = text.trim().isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    ChatController chatController = Get.put(ChatController());
    ProfileController profileController = Get.put(ProfileController());
    CallController callController = Get.put(CallController());

    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new_sharp),
            onPressed: () => Navigator.pop(context),
          ),
          title: InkWell(
            onTap: () {
              Get.to(UserProfilePage(userModel: widget.userModel));
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipOval(
                  child: Image.asset(
                    AssetsImage.boyPic,
                    fit: BoxFit.cover,
                    width: 40,
                    height: 40,
                  ),
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 120,
                      child: Text(
                        widget.userModel.name ?? "User",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    StreamBuilder<UserModel>(
                      stream: chatController.getStatus(widget.userModel.id!),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Text("Checking...");
                        }

                        final userData = snapshot.data;
                        final status = userData?.status ?? "Offline";

                        return Text(
                          status,
                          style: TextStyle(
                            fontSize: 12,
                            color:
                                status == "Online" ? Colors.green : Colors.red,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {
                Get.to(AudioCallPage(target: widget.userModel));
                callController.callAction(
                  widget.userModel,
                  profileController.currentUser.value,
                  "audio",
                );
              },
              icon: Icon(Icons.phone),
            ),
            IconButton(
              onPressed: () {
                Get.to(VideoCallPage(target: widget.userModel));
                callController.callAction(
                  widget.userModel,
                  profileController.currentUser.value,
                  "video",
                );
              },
              icon: Icon(Icons.video_call),
            ),
            SizedBox(width: 5),
          ],
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Expanded(
                child: StreamBuilder<List<ChatModel>>(
                  stream: chatController.getMessages(widget.userModel.id!),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return Center(child: CircularProgressIndicator());
                    }

                    final messages = snapshot.data!;
                    if (messages.isEmpty) {
                      return Center(child: Text("No messages yet"));
                    }

                    return ListView.builder(
                      reverse: true,
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final msg = messages[index];
                        final time = DateFormat(
                          'hh:mm a',
                        ).format(DateTime.parse(msg.timestamp!));

                        return ChatBubble(
                          message: msg.message!,
                          imageUrl: msg.imageUrl ?? "",
                          IsComing:
                              msg.receiverId ==
                              profileController.currentUser.value.id,
                          Status: msg.readStatus ?? "sent",
                          time: time,
                        );
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 8,
            left: 10,
            right: 10,
          ),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 5,
                  spreadRadius: 2,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  AssetsImage.chatGallerySvg,
                  width: 30,
                  height: 30,
                ),
                SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: messageController,
                    maxLines: null,
                    onChanged: _onTextChanged,
                    style: TextStyle(fontSize: 18),
                    decoration: InputDecoration(
                      filled: false,
                      hintText: "Type Message ...",
                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                SizedBox(width: 10),
                InkWell(
                  onTap: () {
                    if (messageController.text.trim().isNotEmpty) {
                      chatController.sendMessage(
                        widget.userModel.id!,
                        messageController.text.trim(),
                        widget.userModel,
                      );
                      messageController.clear();
                      _onTextChanged('');
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    padding: EdgeInsets.all(8),
                    child: SvgPicture.asset(
                      AssetsImage.chatSendSvg,
                      width: 30,
                      height: 30,
                      colorFilter: ColorFilter.mode(
                        Colors.black,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
