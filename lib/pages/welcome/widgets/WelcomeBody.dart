import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:chat_app/config/images.dart';
import 'package:chat_app/config/strings.dart';

class WelcomeBody extends StatelessWidget {
  const WelcomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipOval(
              child: Image.asset(
                AssetsImage.boyPic, // Use correct image reference
                width: 70, // 🔥 Set fixed size
                height: 70, // 🔥 Set fixed size
                fit: BoxFit.cover, // Prevent overflow
              ),
            ),
            SizedBox(width: 10),
            SvgPicture.asset(
              AssetsImage.connectSvg,
              width: 50,
              height: 50,
              colorFilter: ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ), // 🔥 Change color to white
            ),
            SizedBox(width: 10),
            ClipOval(
              child: Image.asset(
                AssetsImage.girlPic, // Use correct image reference
                width: 70, // 🔥 Set fixed size
                height: 70, // 🔥 Set fixed size
                fit: BoxFit.cover, // Prevent overflow
              ),
            ),
          ],
        ),
        SizedBox(height: 40),
        Text(
          WelcomepageString.first,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        Text(
          WelcomepageString.second,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        SizedBox(height: 30),
        Text(WelcomepageString.description, textAlign: TextAlign.center),
      ],
    );
  }
}
