import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/models/match_history.dart';

class HistoryRepository {
  static const String _historyKey = 'match_history';

  Future<MatchHistory> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_historyKey);

    if (jsonString == null) {
      return const MatchHistory();
    }

    try {
      final json = jsonDecode(jsonString) as Map<String, dynamic>;
      return MatchHistory.fromJson(json);
    } catch (e) {
      return const MatchHistory();
    }
  }

  Future<void> saveHistory(MatchHistory history) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(history.toJson());
    await prefs.setString(_historyKey, jsonString);
  }

  Future<void> incrementMatch(String characterName) async {
    final history = await getHistory();
    final currentCount = history.characterMatches[characterName] ?? 0;
    final updatedMatches = Map<String, int>.from(history.characterMatches)
      ..[characterName] = currentCount + 1;

    await saveHistory(MatchHistory(characterMatches: updatedMatches));
  }

  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_historyKey);
  }
}
