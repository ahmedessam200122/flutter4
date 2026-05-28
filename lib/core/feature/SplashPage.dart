import 'dart:ui';

import 'package:easy_splash_screen/easy_splash_screen.dart';

import 'package:flutter/material.dart';
import 'package:nectar/core/feature/login.dart';

class SplashPage extends StatefulWidget {
   const SplashPage({super.key});

  @override
  _SplashPageState createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  Widget build(BuildContext context) {
    return EasySplashScreen(
      logo: Image.asset("assets/images/1.png"),
      
      backgroundColor: const Color(0xff53B175),
      title: Text("Nectar",style: TextStyle(color: Colors.white,fontSize:30,fontWeight: FontWeight.bold),),

      showLoader: false,
     
      navigator: Login(),
      durationInSeconds: 3,
    );
  }
}