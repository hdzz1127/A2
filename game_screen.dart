import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodel/game_controller.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<GameController>();
    final inputController = TextEditingController();

    if (controller.isGameOver) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => AlertDialog(
            title: const Text("Game Over",
                style: TextStyle(fontWeight: FontWeight.bold)),
            content:
                Text("The answer was: ${controller.targetWord.toUpperCase()}"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  controller.resetGame();
                },
                child: const Text("New Game"),
              )
            ],
          ),
        );
      });
    }

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text("Purrdle",
            style: TextStyle(fontWeight: FontWeight.w900)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(
                "Wins: ${controller.wins} | Losses: ${controller.losses}",
                style: const TextStyle(fontSize: 16, color: Colors.grey)),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 6,
              itemBuilder: (context, i) {
                String guess = i < controller.guesses.length
                    ? controller.guesses[i]
                    : "     ";
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    bool isFilled = i < controller.guesses.length;
                    return Container(
                      margin: const EdgeInsets.all(5),
                      width: 55,
                      height: 55,
                      decoration: BoxDecoration(
                        color: isFilled
                            ? controller.getLetterColor(guess, index)
                            : Colors.white,
                        border: Border.all(
                            color: isFilled
                                ? Colors.transparent
                                : Colors.grey.shade300,
                            width: 2),
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          if (isFilled)
                            BoxShadow(
                                color: Colors.grey.withOpacity(0.3),
                                blurRadius: 4,
                                offset: const Offset(2, 2))
                        ],
                      ),
                      child: Center(
                        child: Text(
                          isFilled ? guess[index].toUpperCase() : "",
                          style: const TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                      ),
                    );
                  }),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: inputController,
                    maxLength: 5,
                    decoration: InputDecoration(
                      hintText: "Enter 5-letter word",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    controller.submitGuess(inputController.text);
                    inputController.clear();
                  },
                  style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 20)),
                  child: const Text("Submit"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
