import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CardStorageService {
  static const String _dismissedCardsKey = 'dismissed_cards';
  static const String _remindedCardsKey = 'reminded_cards';

  // get dismissed cards
  static Future<Set<int>> getDismissedCards() async {
    final prefs = await SharedPreferences.getInstance();
    final dismissedJson = prefs.getString(_dismissedCardsKey);
    if (dismissedJson != null) {
      final List<dynamic> dismissedList = json.decode(dismissedJson);
      return dismissedList.cast<int>().toSet();
    }
    return <int>{};
  }

  // Add card to dismissed list
  static Future<void> dismissCard(int cardId) async {
    final prefs = await SharedPreferences.getInstance();
    final dismissedCards = await getDismissedCards();
    dismissedCards.add(cardId);
    await prefs.setString(
      _dismissedCardsKey,
      json.encode(dismissedCards.toList()),
    );

    // Remove from reminded list if it exists there
    await removeFromReminded(cardId);
  }

  // Get reminded cards
  static Future<Set<int>> getRemindedCards() async {
    final prefs = await SharedPreferences.getInstance();
    final remindedJson = prefs.getString(_remindedCardsKey);
    if (remindedJson != null) {
      final List<dynamic> remindedList = json.decode(remindedJson);
      return remindedList.cast<int>().toSet();
    }
    return <int>{};
  }

  // Add card to reminded list
  static Future<void> remindCardLater(int cardId) async {
    final prefs = await SharedPreferences.getInstance();
    final remindedCards = await getRemindedCards();
    remindedCards.add(cardId);
    await prefs.setString(
      _remindedCardsKey,
      json.encode(remindedCards.toList()),
    );
  }

  // Remove card from reminded list (when it's shown again)
  static Future<void> removeFromReminded(int cardId) async {
    final prefs = await SharedPreferences.getInstance();
    final remindedCards = await getRemindedCards();
    remindedCards.remove(cardId);
    await prefs.setString(
      _remindedCardsKey,
      json.encode(remindedCards.toList()),
    );
  }

  // Clear all reminded cards (call on app start)
  static Future<void> clearRemindedCardsOnAppStart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_remindedCardsKey);
  }

  // Check if card should be shown
  static Future<bool> shouldShowCard(int cardId) async {
    final dismissedCards = await getDismissedCards();
    final remindedCards = await getRemindedCards();

    // Don't show dismissed cards (permanent)
    if (dismissedCards.contains(cardId)) {
      return false;
    }

    // Don't show reminded cards (temporary - until app restart)
    if (remindedCards.contains(cardId)) {
      return false;
    }

    return true;
  }

  // Clear all storage (for testing)
  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_dismissedCardsKey);
    await prefs.remove(_remindedCardsKey);
  }
}
