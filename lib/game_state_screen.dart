import 'package:assessment_2048/game_screen_state.dart';
import 'package:flutter/material.dart';

class Game2048App extends StatelessWidget {
  const Game2048App({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '2048 Game',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: const Color(0xFFFAF8EF),
      ),
      home: const GameScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
