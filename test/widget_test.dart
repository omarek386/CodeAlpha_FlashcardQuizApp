import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:code_alpha_flashcard_quiz_app/main.dart';
import 'package:code_alpha_flashcard_quiz_app/providers/flashcard_provider.dart';
import 'package:code_alpha_flashcard_quiz_app/models/flashcard.dart';

import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('Flashcard Unit Tests', () {
    test('Flashcard toJson and fromJson serialization works', () {
      final card = Flashcard(id: 'test_1', front: 'Q1', back: 'A1');
      final json = card.toJson();
      
      expect(json['id'], 'test_1');
      expect(json['front'], 'Q1');
      expect(json['back'], 'A1');

      final parsed = Flashcard.fromJson(json);
      expect(parsed.id, 'test_1');
      expect(parsed.front, 'Q1');
      expect(parsed.back, 'A1');
    });

    test('Flashcard copyWith works', () {
      final card = Flashcard(id: 'test_1', front: 'Q1', back: 'A1');
      final updated = card.copyWith(front: 'New Q');
      
      expect(updated.id, 'test_1');
      expect(updated.front, 'New Q');
      expect(updated.back, 'A1');
    });
  });

  group('Flashcard State Management Tests', () {
    testWidgets('Initializes with default cards and cycles next/prev', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (_) => FlashcardProvider(),
          child: const FlashcardQuizApp(),
        ),
      );

      // Verify that the title is rendered
      expect(find.text('CodeAlpha Flashcards'), findsOneWidget);

      // Wait for provider to load default cards
      await tester.pumpAndSettle();

      // Verify first default card is displayed
      expect(find.text('What does HTML stand for?'), findsOneWidget);

      // Tap next button (there should be two buttons "Previous" and "Next")
      final nextButton = find.text('Next');
      expect(nextButton, findsOneWidget);
      await tester.ensureVisible(nextButton);
      await tester.tap(nextButton);
      await tester.pumpAndSettle();

      // Verify second card is shown
      expect(find.text('What is the search time complexity of a Balanced Binary Search Tree (BST)?'), findsOneWidget);
    });

    testWidgets('Flipping card state updates correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (_) => FlashcardProvider(),
          child: const FlashcardQuizApp(),
        ),
      );
      await tester.pumpAndSettle();

      // Starts showing 'Show Answer'
      final showAnswerFinder = find.text('Show Answer');
      expect(showAnswerFinder, findsOneWidget);
      expect(find.text('Show Question'), findsNothing);

      // Tap 'Show Answer' button
      await tester.ensureVisible(showAnswerFinder);
      await tester.tap(showAnswerFinder);
      await tester.pumpAndSettle();

      // Now shows 'Show Question'
      expect(find.text('Show Question'), findsOneWidget);
      expect(find.text('Show Answer'), findsNothing);
    });
  });
}
