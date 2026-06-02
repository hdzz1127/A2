import 'package:flutter/material.dart';
import 'dart:math';
import 'package:flutter/services.dart' show rootBundle;

class GameController extends ChangeNotifier {
  String _targetWord = 'apple';
  final List<String> _guesses = [];
  int _wins = 0;
  int _losses = 0;
  bool _isGameOver = false;

  List<String> get guesses => _guesses;
  int get wins => _wins;
  int get losses => _losses;
  bool get isGameOver => _isGameOver;
  String get targetWord => _targetWord;

  GameController() {
    _loadDictionary();
  }

  Future<void> _loadDictionary() async {
    final data = await rootBundle.loadString('assets/english_dict.txt');
    final dict = data
        .split('\n')
        .map((w) => w.trim().toLowerCase())
        .where((w) => w.length == 5)
        .toList();
    _targetWord = dict[Random().nextInt(dict.length)];
    notifyListeners();
  }

  void submitGuess(String guess) {
    if (guess.length != 5 || _isGameOver) return;
    _guesses.add(guess.toLowerCase());

    if (guess.toLowerCase() == _targetWord) {
      _wins++;
      _isGameOver = true;
    } else if (_guesses.length >= 6) {
      _losses++;
      _isGameOver = true;
    }
    notifyListeners();
  }

  Color getLetterColor(String guess, int index) {
    String letter = guess[index].toLowerCase();
    if (letter == _targetWord[index]) return Colors.green;
    if (_targetWord.contains(letter)) return Colors.orange;
    return Colors.grey.shade400;
  }

  void resetGame() {
    _guesses.clear();
    _isGameOver = false;
    _loadDictionary();
  }
}
