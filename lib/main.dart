import 'package:flutter/material.dart';
import 'package:nectar/core/profile/account.dart';
import 'core/feature/SplashPage.dart';
import 'core/feature/signup.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
     home:SplashPage() ,
    routes: {
    '/Signup': (context) => const Signup(),
    '/_Account': (context) => const Account(),
  },
    );
  }
}

