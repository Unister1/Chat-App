import 'package:chat_app/pages/Auth/AuthPage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:chat_app/config/images.dart';
import 'package:swipeable_button_view/swipeable_button_view.dart';

class WelcomeFooterButton extends StatefulWidget {
  const WelcomeFooterButton({super.key});

  @override
  State<WelcomeFooterButton> createState() => _WelcomeFooterButtonState();
}

class _WelcomeFooterButtonState extends State<WelcomeFooterButton> {
  bool isFinished = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // Outer color
        borderRadius: BorderRadius.circular(40),
      ),
      padding: const EdgeInsets.all(1),
      child: SwipeableButtonView(
        buttonText: "Slide to Connect",
        buttontextstyle: Theme.of(context).textTheme.bodyLarge,

        buttonWidget: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.cyan, // Background color of the icon
            shape: BoxShape.circle,
            // Makes it round
          ),
          // Adds some space inside
          child: SvgPicture.asset(
            AssetsImage.plugSvg,
            width: 30,
            //color: Theme.of(context).colorScheme.error, // Icon color
          ),
        ),
        activeColor: Theme.of(context).colorScheme.primaryContainer,
        isFinished: isFinished,
        onWaitingProcess: () {
          Future.delayed(const Duration(microseconds: 100), () {
            setState(() {
              isFinished = true;
            });
          });
        },
        onFinish: () async {
          setState(() {
            isFinished = false; // Small loading effect before transition
          });
          //await Future.delayed(const Duration(milliseconds: 500));
          Navigator.push(
            context,
            PageRouteBuilder(
              pageBuilder:
                  (context, animation, secondaryAnimation) => AuthPage(),
              transitionsBuilder: (
                context,
                animation,
                secondaryAnimation,
                child,
              ) {
                return FadeTransition(opacity: animation, child: child);
              },
              transitionDuration: Duration(
                microseconds: 200,
              ), // Fast transition
            ),
          );
        },
      ),
    );
  }
}
