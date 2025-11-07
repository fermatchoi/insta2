import 'package:flutter/material.dart';
import 'package:insta2/constants/material_white.dart';
import 'package:insta2/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Homepage(),
      theme: ThemeData(primarySwatch: white),
    );
  }
}
