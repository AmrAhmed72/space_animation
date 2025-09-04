import 'package:flutter/material.dart';
import 'package:space_app/ExploreScreen.dart';
import 'package:space_app/HomeScreen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        "ExploreScreen": (context) =>  ExploreScreen(),
        "HomeScreen": (context) =>  HomeScreen(),
      },
      initialRoute: "ExploreScreen",
    );
  }
}