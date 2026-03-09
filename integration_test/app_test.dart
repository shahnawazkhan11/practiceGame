import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:practicedessert/main.dart';
import 'package:practicedessert/pause_page.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('App Navigation Flow', () {
    testWidgets('Home → Username → Game flow', (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Verify home page shows
      expect(find.text('French Dessert Collector'), findsOneWidget);
      expect(find.text('Game Start'), findsOneWidget);

      // Tap "Game Start" to go to Username page
      await tester.tap(find.text('Game Start'));
      await tester.pumpAndSettle();

      // Verify Username page
      expect(find.text('Username page'), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);

      // Enter a username and tap Enter
      await tester.enterText(find.byType(TextField), 'TestPlayer');
      await tester.tap(find.text('Enter'));
      await tester.pumpAndSettle();

      // Verify Game page loaded (HUD elements visible)
      expect(find.textContaining('Score:'), findsOneWidget);
      expect(find.textContaining('HP:'), findsOneWidget);
      expect(find.textContaining('Time:'), findsOneWidget);
    });

    testWidgets('Username page blocks empty input', (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Game Start'));
      await tester.pumpAndSettle();

      // Try to enter game with empty username
      await tester.tap(find.text('Enter'));
      await tester.pumpAndSettle();

      // Should still be on username page
      expect(find.text('Username page'), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);
    });
  });

  group('Game Mechanics', () {
    testWidgets('Pause and resume works', (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Navigate to game
      await tester.tap(find.text('Game Start'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'TestPlayer');
      await tester.tap(find.text('Enter'));
      await tester.pumpAndSettle();

      // Tap pause button
      await tester.tap(find.byIcon(Icons.pause));
      await tester.pumpAndSettle();

      // Verify pause page is shown
      expect(find.byType(Pausepage), findsOneWidget);
      expect(find.text('Continue'), findsOneWidget);
      expect(find.text('Restart'), findsOneWidget);
      expect(find.text('Quit'), findsOneWidget);

      // Tap Continue to resume
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      // Back on game page
      expect(find.textContaining('Score:'), findsOneWidget);
      expect(find.textContaining('HP:'), findsOneWidget);
    });

    testWidgets('Game HUD shows correct initial values', (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Navigate to game
      await tester.tap(find.text('Game Start'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'TestPlayer');
      await tester.tap(find.text('Enter'));
      await tester.pumpAndSettle();

      // Verify initial HUD values
      expect(find.text('Score: 0'), findsOneWidget);
      expect(find.text('HP: 3'), findsOneWidget);
      expect(find.text('Time: 30'), findsOneWidget);
    });
  });
}
