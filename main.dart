import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodel/game_controller.dart';
import 'game_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => GameController(),
      child: const MaterialApp(home: GameScreen()),
    ),
  );
}
