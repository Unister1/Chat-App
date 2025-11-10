import 'package:chat_app/config/images.dart';
import 'package:flutter/material.dart';

class ChatTile extends StatelessWidget {
  final String imageURL;
  final String name;
  final String lastchat;
  final String lasttime;

  const ChatTile({
    super.key,
    required this.imageURL,
    required this.name,
    required this.lastchat,
    required this.lasttime,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 13, top: 10, right: 13),
        child: Row(
          children: [
            ClipOval(
              child: Image.asset(
                imageURL,
                fit: BoxFit.cover,
                width: 55,
                height: 55,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize:
                          Theme.of(context).textTheme.bodyLarge!.fontSize! + 1,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    lastchat,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontSize:
                          Theme.of(context).textTheme.labelMedium!.fontSize! -
                          1,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Text(
              lasttime,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontSize:
                    Theme.of(context).textTheme.labelMedium!.fontSize! - 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
