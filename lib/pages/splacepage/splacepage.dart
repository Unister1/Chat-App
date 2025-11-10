import 'package:chat_app/config/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:chat_app/Controller/SplaceController.dart';

class Splacepage extends StatelessWidget {
  const Splacepage({super.key});

  @override
  Widget build(BuildContext context) {
    SplaceController splacecontroller = Get.put(SplaceController());
    return Scaffold(
      body: Center(child: SvgPicture.asset(AssetsImage.appIconSvg)),
    );
  }
}
