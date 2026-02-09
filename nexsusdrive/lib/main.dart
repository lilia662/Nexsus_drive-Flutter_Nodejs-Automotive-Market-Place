import 'package:flutter/material.dart';
import 'package:nexsusdrive/Models/Models.dart';
import 'package:nexsusdrive/pages/Splashscreen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => UserModel()),
      ChangeNotifierProvider(create: (context) => Product()),
      ChangeNotifierProvider(create: (context) => CategorieModel()),
      ChangeNotifierProvider(create: (context) => MagazinModel()),
      ],
      child: MaterialApp(
        title: 'NexsusDrive',
        theme: ThemeData(
          colorScheme:
              ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 0, 22, 54)),
          useMaterial3: true,
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
