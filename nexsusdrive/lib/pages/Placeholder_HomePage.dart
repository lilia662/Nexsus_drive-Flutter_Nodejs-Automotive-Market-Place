import 'package:flutter/material.dart';
import 'package:nexsusdrive/pages/Sign_up.dart';
import 'package:nexsusdrive/pages/login.dart';

class PHomePage extends StatelessWidget {
  const PHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("HomePage"),
        ),
        body: Center(
          child: Column(
            children: [
               ElevatedButton(
                onPressed: () {Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => Sign_Up()));},
                child: Text("SignUP"),
              ),
              ElevatedButton(
                onPressed: () {Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => Login_Screen()));},
                child: Text("Sigiin"),
              ),
            ],
          ),
        ));
  }
}
