import 'package:fampay_assignment/ui/screens/contextual_cards_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fampay Assignment',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ContextualCardScreen(), // Set your container as the home screen
    );
  }
}
