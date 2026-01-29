/// Storage Service - Handles data persistence with Hive
import 'dart:convert';
import 'package:hive/hive.dart';
import '../models/index.dart';

class StorageService {
  static const String _characterBoxName = 'character_box';
  static const String _questsBoxName = 'quests_box';
  static const String _achievementsBoxName = 'achievements_box';

  late Box<String> _characterBox;
  late Box<String> _questsBox;
  late Box<String> _achievementsBox;

  /// Initialize storage
  Future<void> initialize() async {
    try {
      _characterBox = await Hive.openBox<String>(_characterBoxName);
      _questsBox = await Hive.openBox<String>(_questsBoxName);
      _achievementsBox = await Hive.openBox<String>(_achievementsBoxName);
    } catch (e) {
      print('Error initializing storage: $e');
    }
  }

  /// Save character data
  Future<void> saveCharacter(Character character) async {
    try {
      final json = jsonEncode(character.toJson());
      await _characterBox.put('current_character', json);
    } catch (e) {
      print('Error saving character: $e');
    }
  }

  /// Load character data
  Character? loadCharacter() {
    try {
      final json = _characterBox.get('current_character');
      if (json == null) return null;
      final data = jsonDecode(json);
      return Character.fromJson(data);
    } catch (e) {
      print('Error loading character: $e');
      return null;
    }
  }

  /// Save all quests
  Future<void> saveQuests(List<Quest> quests) async {
    try {
      await _questsBox.clear();
      for (var quest in quests) {
        final json = jsonEncode(quest.toJson());
        await _questsBox.put(quest.id, json);
      }
    } catch (e) {
      print('Error saving quests: $e');
    }
  }

  /// Load all quests
  List<Quest> loadQuests() {
    try {
      final quests = <Quest>[];
      for (var entry in _questsBox.values) {
        final data = jsonDecode(entry);
        quests.add(Quest.fromJson(data));
      }
      return quests;
    } catch (e) {
      print('Error loading quests: $e');
      return [];
    }
  }

  /// Save all achievements
  Future<void> saveAchievements(List<Achievement> achievements) async {
    try {
      await _achievementsBox.clear();
      for (var achievement in achievements) {
        final json = jsonEncode(achievement.toJson());
        await _achievementsBox.put(achievement.id, json);
      }
    } catch (e) {
      print('Error saving achievements: $e');
    }
  }

  /// Load all achievements
  List<Achievement> loadAchievements() {
    try {
      final achievements = <Achievement>[];
      for (var entry in _achievementsBox.values) {
        final data = jsonDecode(entry);
        achievements.add(Achievement.fromJson(data));
      }
      return achievements.isNotEmpty
          ? achievements
          : Achievement.STANDARD_ACHIEVEMENTS;
    } catch (e) {
      print('Error loading achievements: $e');
      return Achievement.STANDARD_ACHIEVEMENTS;
    }
  }

  /// Save last quest generation date
  Future<void> saveLastGenerationDate(DateTime date) async {
    try {
      await _characterBox.put('last_generation_date', date.toIso8601String());
    } catch (e) {
      print('Error saving generation date: $e');
    }
  }

  /// Load last quest generation date
  DateTime? loadLastGenerationDate() {
    try {
      final dateStr = _characterBox.get('last_generation_date');
      if (dateStr == null) return null;
      return DateTime.parse(dateStr);
    } catch (e) {
      print('Error loading generation date: $e');
      return null;
    }
  }

  /// Clear all data (for reset)
  Future<void> clearAll() async {
    try {
      await _characterBox.clear();
      await _questsBox.clear();
      await _achievementsBox.clear();
    } catch (e) {
      print('Error clearing storage: $e');
    }
  }

  /// Delete specific quest
  Future<void> deleteQuest(String questId) async {
    try {
      await _questsBox.delete(questId);
    } catch (e) {
      print('Error deleting quest: $e');
    }
  }
}
