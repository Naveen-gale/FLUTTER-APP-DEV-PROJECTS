// ignore: depend_on_referenced_packages
import 'package:mapapp/screens/home_screen.dart';
import 'package:flutter/material.dart';
// ignore: unused_import

void main() {
  runApp(const CityNavigationApp());
}

class CityNavigationApp extends StatelessWidget {
  const CityNavigationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'City Navigation System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}
