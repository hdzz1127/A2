import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:purrdle/game_screen.dart';
import 'package:purrdle/viewmodel/game_controller.dart';

void main() {
  testWidgets('Purrdle UI test', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => GameController(),
        child: const MaterialApp(
          home: GameScreen(),
        ),
      ),
    );

    expect(find.byType(GameScreen), findsOneWidget);
    expect(find.text('Wins: 0'), findsOneWidget);
    expect(find.text('Losses: 0'), findsOneWidget);
  });
}
