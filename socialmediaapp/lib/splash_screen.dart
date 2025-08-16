import 'dart:async';

import 'package:flutter/material.dart';
import 'package:socialmediaapp/Pages/auth/view/login_screen.dart';
import 'package:socialmediaapp/Pages/home/view/dashboard.dart';
import 'package:socialmediaapp/utils/constants/images.dart';
class SplashScreen extends StatefulWidget {
  final bool isLoggedIn;
  final String fullName;
  const SplashScreen({super.key, required this.isLoggedIn,required this.fullName});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      if (widget.isLoggedIn) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => Dashboard(fullName: widget.fullName,)),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => LoginScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(Simages.applogo, width: 200),
      ),
    );
  }
}
