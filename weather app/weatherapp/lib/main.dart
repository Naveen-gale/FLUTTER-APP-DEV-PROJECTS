import 'package:flutter/material.dart';
import 'package:weatherapp/homeScreen.dart';

void main() {
  runApp(const weaterApp());
}

class weaterApp extends StatelessWidget {
  const weaterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'weaterApp',
      theme: ThemeData.dark(),
      home: const HomeScreen(),
    );
  }
}
