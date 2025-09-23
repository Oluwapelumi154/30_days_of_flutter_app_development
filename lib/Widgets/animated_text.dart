import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';

class AnimatedTextWidget extends StatelessWidget {
  const AnimatedTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Animated Text'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedTextKit(
                animatedTexts: [
                  TyperAnimatedText("Oluwapelumi",
                      textStyle:
                          TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                      speed: Duration(milliseconds: 100))
                ],
                totalRepeatCount: 4,
                pause: Duration(milliseconds: 200),
                displayFullTextOnTap: true,
                stopPauseOnTap: true,
              ),
              AnimatedTextKit(
                animatedTexts: [
                  RotateAnimatedText(
                    "Orebayo Oluwapelumi",
                    textStyle:
                        TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                  RotateAnimatedText(
                    "Orebayo Oluwapelumi",
                    textStyle:
                        TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  )
                ],
              )
            ],
          ),
        ));
  }
}
