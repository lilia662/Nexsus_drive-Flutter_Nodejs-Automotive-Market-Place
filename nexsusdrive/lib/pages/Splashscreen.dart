import 'dart:async';
import 'package:flutter/material.dart';
import 'package:nexsusdrive/Models/Models.dart';
import 'package:nexsusdrive/pages/Placeholder_HomePage.dart';
import 'package:nexsusdrive/pages/homepage.dart';
import 'package:nexsusdrive/pages/lesmagasin.dart';
import 'package:nexsusdrive/pages/login.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void initState() {
    super.initState();
    _loginAndNavigate();
  }

  void _loginAndNavigate() async {
    // This should be the correct method name
    bool isLoggedIn = await Provider.of<UserModel>(context, listen: false)
        .loginwithtoken(context);
    const splashDuration = Duration(seconds: 2);
    Timer(splashDuration, () {
      if (isLoggedIn) {
        
          
       
          
         
      } else {
        print("Logged in with token didn't work");
        Navigator.of(context)
            .pushReplacement(MaterialPageRoute(builder: (_) => Login_Screen()));
      }
    });
  }

  void Navigate() {
    const Splachduration = Duration(seconds: 4);
    Timer(Splachduration, () {
      Navigator.of(context)
          .pushReplacement(MaterialPageRoute(builder: (_) => Login_Screen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('lib/images/splashscreen.png'),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
