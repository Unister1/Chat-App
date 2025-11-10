import 'package:chat_app/config/images.dart';
import 'package:chat_app/config/strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class WelcomeHeading extends StatelessWidget {
  const WelcomeHeading({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              AssetsImage.appIconSvg,
              width: 80, // 🔥 Adjust size as needed
              height: 80, // 🔥 Adjust size as needed
            ),
          ],
        ),
        SizedBox(height: 10),
        Text(
          AppString.appName,
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(),
        ),
      ],
    );
  }
}
