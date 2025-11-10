import 'package:chat_app/config/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  final bool IsComing;
  final String time;
  final String Status;
  final String imageUrl;
  const ChatBubble({
    super.key,
    required this.message,
    required this.IsComing,
    required this.time,
    required this.Status,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment:
            IsComing ? CrossAxisAlignment.start : CrossAxisAlignment.end,
        children: [
          Container(
            padding: EdgeInsets.all(8),
            constraints: BoxConstraints(
              minWidth: 0,
              maxWidth: MediaQuery.sizeOf(context).width / 1.5,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius:
                  IsComing
                      ? BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                        bottomLeft: Radius.circular(0),
                        bottomRight: Radius.circular(10),
                      )
                      : BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                        bottomLeft: Radius.circular(10),
                        bottomRight: Radius.circular(0),
                      ),
            ),
            child:
                imageUrl == ""
                    ? Text(message)
                    : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),

                          child: Image.network(imageUrl),
                        ),
                        SizedBox(height: 5),
                        Text(message),
                      ],
                    ),
          ),
          SizedBox(height: 3),
          Row(
            mainAxisAlignment:
                IsComing ? MainAxisAlignment.start : MainAxisAlignment.end,
            children: [
              Text(
                time,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontSize: 13, // Make the font smaller for all messages
                ),
              ),
              if (!IsComing) ...[
                SizedBox(width: 5),
                SvgPicture.asset(
                  Status == "read"
                      ? AssetsImage.ChatStatusSvg
                      : AssetsImage.singletickSvg,
                  width:
                      Status == "read"
                          ? 20
                          : 15, // Different width for single and double tick
                  color: Status == "read" ? null : Colors.white,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
