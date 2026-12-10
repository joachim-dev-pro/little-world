import 'package:flutter/material.dart';
import 'package:little_world/game/screens/game_screen.dart';


void main() {
  runApp(const LittleWorldApp());
}


class LittleWorldApp extends StatelessWidget {
  const LittleWorldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Little World',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const GameScreen(),
    );
  }
}