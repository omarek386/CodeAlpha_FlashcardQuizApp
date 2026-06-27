import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/flashcard.dart';

class FlashcardProvider with ChangeNotifier {
  static const String _storageKey = 'code_alpha_flashcards';

  List<Flashcard> _cards = [];
  int _currentIndex = 0;
  bool _isFlipped = false;
  bool _isLoading = true;

  List<Flashcard> get cards => _cards;
  int get currentIndex => _currentIndex;
  bool get isFlipped => _isFlipped;
  bool get isLoading => _isLoading;

  Flashcard? get currentCard {
    if (_cards.isEmpty || _currentIndex < 0 || _currentIndex >= _cards.length) {
      return null;
    }
    return _cards[_currentIndex];
  }

  FlashcardProvider() {
    _loadFromPrefs();
  }

  /// Toggle the flipped state of the current card (FR-1.2)
  void toggleFlip() {
    _isFlipped = !_isFlipped;
    notifyListeners();
  }

  /// Reset flip state back to front (FR-1.4)
  void resetFlip() {
    if (_isFlipped) {
      _isFlipped = false;
      notifyListeners();
    }
  }

  /// Go to the next card (FR-1.3). Automatically resets flip state to front (FR-1.4).
  void nextCard() {
    if (_cards.isEmpty) return;
    _currentIndex = (_currentIndex + 1) % _cards.length;
    _isFlipped = false;
    notifyListeners();
  }

  /// Go to the previous card (FR-1.3). Automatically resets flip state to front (FR-1.4).
  void previousCard() {
    if (_cards.isEmpty) return;
    _currentIndex = (_currentIndex - 1 + _cards.length) % _cards.length;
    _isFlipped = false;
    notifyListeners();
  }

  /// Jump to a specific card index
  void selectCard(int index) {
    if (index >= 0 && index < _cards.length) {
      _currentIndex = index;
      _isFlipped = false;
      notifyListeners();
    }
  }

  /// Create a new flashcard (FR-2.1)
  Future<void> addCard(String front, String back) async {
    final newCard = Flashcard(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      front: front.trim(),
      back: back.trim(),
    );
    _cards.add(newCard);
    await _saveToPrefs();
    notifyListeners();
  }

  /// Update an existing flashcard (FR-2.3)
  Future<void> updateCard(String id, String front, String back) async {
    final index = _cards.indexWhere((card) => card.id == id);
    if (index != -1) {
      _cards[index] = _cards[index].copyWith(
        front: front.trim(),
        back: back.trim(),
      );
      await _saveToPrefs();
      notifyListeners();
    }
  }

  /// Delete a flashcard (FR-2.4)
  Future<void> deleteCard(String id) async {
    final index = _cards.indexWhere((card) => card.id == id);
    if (index != -1) {
      _cards.removeAt(index);
      // Adjust currentIndex if it's now out of bounds
      if (_currentIndex >= _cards.length) {
        _currentIndex = _cards.isEmpty ? 0 : _cards.length - 1;
      }
      _isFlipped = false;
      await _saveToPrefs();
      notifyListeners();
    }
  }

  /// Load flashcards from Shared Preferences (NFR-2.1)
  Future<void> _loadFromPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? serializedCards = prefs.getString(_storageKey);

      if (serializedCards != null) {
        final List<dynamic> decodedList = jsonDecode(serializedCards) as List<dynamic>;
        _cards = decodedList
            .map((item) => Flashcard.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        // Initialize with default cards if empty/first install
        _cards = _getDefaultCards();
        await _saveToPrefs();
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error loading flashcards from SharedPreferences: $e');
      }
      // Fallback
      _cards = _getDefaultCards();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Save flashcards to Shared Preferences (NFR-2.1)
  Future<void> _saveToPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String serializedCards = jsonEncode(_cards.map((c) => c.toJson()).toList());
      await prefs.setString(_storageKey, serializedCards);
    } catch (e) {
      if (kDebugMode) {
        print('Error saving flashcards to SharedPreferences: $e');
      }
    }
  }

  /// Preloaded sample cards
  List<Flashcard> _getDefaultCards() {
    return [
      Flashcard(
        id: 'default_1',
        front: 'What does HTML stand for?',
        back: 'HyperText Markup Language - the standard markup language for documents designed to be displayed in a web browser.',
      ),
      Flashcard(
        id: 'default_2',
        front: 'What is the search time complexity of a Balanced Binary Search Tree (BST)?',
        back: 'O(log n) - because at each step, you eliminate half of the remaining elements from the search space.',
      ),
      Flashcard(
        id: 'default_3',
        front: 'What is Flutter?',
        back: 'Google\'s open-source UI software development kit (SDK) used to develop cross-platform applications from a single codebase.',
      ),
      Flashcard(
        id: 'default_4',
        front: 'What is Dart?',
        back: 'A client-optimized, object-oriented, class-defined programming language developed by Google, used heavily to build Flutter applications.',
      ),
    ];
  }
}
