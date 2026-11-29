import 'package:flutter/material.dart';
import 'package:untitled43/test.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String name = "WELCOME";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
            body: LearnProvider()
        )
    );
  }
}
