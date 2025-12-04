import 'dart:async';

import 'package:flutter/material.dart';
import 'package:whatsappclon/screen/widgets/onBording/onbordingscreen.dart';
import 'package:whatsappclon/screen/widgets/uihelper.dart';

class Splashscreen extends StatefulWidget {
  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Onbordingscreen(),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
            child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset("assets/images/whatsapp 1.png"),
        SizedBox(
          height: 20,
        ),
        UiHelper.CustomText(
            text: "whatsapp", height: 20, fontWeight: FontWeight.bold),
      ],
    )));
  }
}
