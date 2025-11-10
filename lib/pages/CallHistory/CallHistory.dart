import 'package:chat_app/config/images.dart';
import 'package:chat_app/pages/Home/widget/ChatTile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../Controller/CallController.dart';
import '../../Model/AudioCall.dart';

class CallHistory extends StatelessWidget {
  const CallHistory({super.key});

  @override
  Widget build(BuildContext context) {
    final CallController callController = Get.find<CallController>();

    return Scaffold(
      appBar: AppBar(title: Text("Call History")),
      body: Column(
        children: [
          SizedBox(height: 16),
          Expanded(
            child: StreamBuilder<List<CallModel>>(
              stream: callController.getGlobalCallHistory(),

              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(child: Text("No call history found."));
                }

                final calls = snapshot.data!;

                return ListView.builder(
                  itemCount: calls.length,
                  itemBuilder: (context, index) {
                    final call = calls[index];

                    // Show the other person in the call as the "name"
                    final isCaller =
                        call.callerUid == callController.auth.currentUser?.uid;
                    final displayName =
                        isCaller
                            ? call.receiverName ?? "Unknown"
                            : call.callerName ?? "Unknown";
                    final displayImage =
                        isCaller
                            ? call.receiverPic ?? AssetsImage.boyPic
                            : call.callerPic ?? AssetsImage.boyPic;

                    DateTime timestamp =
                        DateTime.tryParse(call.timestamp ?? '') ??
                        DateTime.now();
                    String formattedTime = DateFormat(
                      'hh:mm a',
                    ).format(timestamp);

                    return ChatTile(
                      imageURL: displayImage,
                      name: displayName,
                      lastchat: call.type ?? "...",
                      lasttime: formattedTime,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
