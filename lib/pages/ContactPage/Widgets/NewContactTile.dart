import 'package:flutter/material.dart';

class NewContactTile extends StatelessWidget {
  final String btnName;
  final IconData icon;
  final VoidCallback onTap;

  const NewContactTile({
    super.key,
    required this.btnName,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Theme.of(context).colorScheme.primaryContainer,
        ),
        child: Row(
          children: [
            // Circular blue background icon
            CircleAvatar(
              radius: 25,
              backgroundColor: Colors.blue,
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 17), // Reduced spacing between icon and text
            Text(
              btnName,
              style: TextStyle(
                fontSize: 18, // slightly smaller for balance
                color: Colors.white,
                fontWeight: FontWeight.w600, // slightly lighter for balance
              ),
            ),
          ],
        ),
      ),
    );
  }
}
