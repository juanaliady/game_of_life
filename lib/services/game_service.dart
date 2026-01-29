/// Game Service - Manages core game logic and state
import 'dart:async';
import '../models/index.dart';
import '../config/game_config.dart';

class GameService {
  late Character character;
  late List<Quest> allQuests;
  late List<Achievement> achievements;
  
  // Track last daily generation to ensure only once per day
  DateTime? lastGenerationDate;

  // Controllers for reactive updates
  final StreamController<Character> _characterController =
      StreamController<Character>.broadcast();
  final StreamController<List<Quest>> _questsController =
      StreamController<List<Quest>>.broadcast();
  final StreamController<Achievement> _achievementController =
      StreamController<Achievement>.broadcast();

  // Streams
  Stream<Character> get characterStream => _characterController.stream;
  Stream<List<Quest>> get questsStream => _questsController.stream;
  Stream<Achievement> get achievementStream => _achievementController.stream;

  GameService() {
    _initialize();
  }

  void _initialize() {
    // Initialize character
    character = Character(
      id: 'player_001',
      name: 'Player',
      lastQuestDate: DateTime.now(),
    );

    // Initialize achievements
    achievements = Achievement.STANDARD_ACHIEVEMENTS;

    // Initialize empty quests list
    allQuests = [];
  }

  /// Complete a quest and apply rewards
  CompletionResult completeQuest(String questId) {
    final questIndex = allQuests.indexWhere((q) => q.id == questId);
    if (questIndex == -1) {
      return CompletionResult(
        success: false,
        message: 'Quest not found',
      );
    }

    final quest = allQuests[questIndex];
    if (quest.status == QuestStatus.completed) {
      return CompletionResult(
        success: false,
        message: 'Quest already completed',
      );
    }

    // Mark quest as complete
    quest.complete();

    // Update character streak
    character.updateStreak(DateTime.now());
    character.questsCompleted++;

    // Calculate XP reward with multipliers
    int baseXP = quest.getXPReward();
    double streakMultiplier = character.getStreakMultiplier();
    double disciplineMultiplier = character.getDisciplineMultiplier();
    int totalXP = (baseXP * streakMultiplier * disciplineMultiplier).toInt();

    // Apply XP and check for level up
    bool leveledUp = character.addXP(totalXP);

    // Apply stat rewards
    Map<String, int> statBonuses = {};
    quest.statRewards.forEach((stat, points) {
      character.addStatPoints(stat, points);
      statBonuses[stat] = points;
    });

    // Apply gold rewards
    if (quest.baseGold > 0) {
      double wealthMultiplier = character.getWealthMultiplier();
      character.addGold(quest.baseGold, wealthMultiplier: wealthMultiplier);
    }

    // Check achievements
    _checkAchievements();

    // Notify listeners
    _characterController.add(character);
    _questsController.add(allQuests);

    return CompletionResult(
      success: true,
      message: 'Quest completed!',
      xpGained: totalXP,
      levelUp: leveledUp,
      newLevel: character.level,
      goldGained: quest.baseGold,
      statBonuses: statBonuses,
    );
  }

  /// Create a new quest
  void createQuest(Quest quest) {
    allQuests.add(quest);
    
    // If it's a repeating quest, generate instances for next 3 days
    if (quest.isRepeating) {
      generateRepeatedQuestsForToday();
    }
    
    _questsController.add(allQuests);
  }

  /// Complete an expired quest (user chooses to mark as completed)
  CompletionResult completeExpiredQuest(String questId) {
    final questIndex = allQuests.indexWhere((q) => q.id == questId);
    if (questIndex == -1) {
      return CompletionResult(
        success: false,
        message: 'Quest not found',
      );
    }

    final quest = allQuests[questIndex];
    if (!quest.isExpired) {
      return CompletionResult(
        success: false,
        message: 'This quest is not expired',
      );
    }

    // Apply rewards even though it's late
    quest.completeExpired();
    
    // Apply XP and rewards
    final xpReward = quest.getXPReward();
    final levelUp = character.addXP(xpReward);
    character.addGold(quest.baseGold);

    // Apply stat bonuses
    final statBonuses = <String, int>{};
    quest.statRewards.forEach((stat, amount) {
      character.addStatPoints(stat, amount);
      statBonuses[stat] = amount;
    });

    _checkAchievements();
    _questsController.add(allQuests);

    return CompletionResult(
      success: true,
      message: 'Quest completed (late)!',
      xpGained: xpReward,
      levelUp: levelUp,
      newLevel: character.level,
      goldGained: quest.baseGold,
      statBonuses: statBonuses,
    );
  }

  /// Mark expired quest as failed (keep it failed)
  void keepExpiredQuestFailed(String questId) {
    final questIndex = allQuests.indexWhere((q) => q.id == questId);
    if (questIndex != -1) {
      allQuests[questIndex].keepAsFailed();
      _questsController.add(allQuests);
    }
  }

  /// Update an existing quest
  bool updateQuest(String questId, {
    required String title,
    required String description,
    required String primaryStat,
    required String rarity,
    required int baseXP,
    required int baseGold,
    required DateTime? dueDate,
    List<int>? repeatedDays,
  }) {
    final questIndex = allQuests.indexWhere((q) => q.id == questId);
    if (questIndex == -1) return false;

    final quest = allQuests[questIndex];
    quest.title = title;
    quest.description = description;
    quest.primaryStat = primaryStat;
    quest.rarity = _getRarityFromString(rarity);
    quest.baseXP = baseXP;
    quest.baseGold = baseGold;
    quest.dueDate = dueDate;
    
    if (quest.isRepeating && repeatedDays != null) {
      quest.repeatedDays = repeatedDays;
    }

    _questsController.add(allQuests);
    return true;
  }

  /// Delete a quest
  bool deleteQuest(String questId) {
    final questIndex = allQuests.indexWhere((q) => q.id == questId);
    if (questIndex == -1) return false;
    
    allQuests.removeAt(questIndex);
    _questsController.add(allQuests);
    return true;
  }

  /// Get a quest by ID
  Quest? getQuestById(String questId) {
    try {
      return allQuests.firstWhere((q) => q.id == questId);
    } catch (e) {
      return null;
    }
  }

  /// Helper method to convert string to QuestRarity
  QuestRarity _getRarityFromString(String rarity) {
    switch (rarity.toLowerCase()) {
      case 'uncommon':
        return QuestRarity.uncommon;
      case 'rare':
        return QuestRarity.rare;
      case 'epic':
        return QuestRarity.epic;
      case 'legendary':
        return QuestRarity.legendary;
      default:
        return QuestRarity.common;
    }
  }

  /// Generate repeated quests for today and tomorrow only (max 2 days ahead)
  /// Only runs once per day to prevent duplicate generation
  /// Returns number of quests created
  int generateRepeatedQuestsForToday() {
    final now = DateTime.now();
    
    // Check if we already generated today
    if (lastGenerationDate != null &&
        lastGenerationDate!.year == now.year &&
        lastGenerationDate!.month == now.month &&
        lastGenerationDate!.day == now.day) {
      // Already generated today, skip
      return 0;
    }
    
    // Mark that we're generating today
    lastGenerationDate = now;
    
    int questsCreated = 0;
    
    // Generate quests for next 3 days (today, tomorrow, and day after)
    for (int dayOffset = 0; dayOffset <= 2; dayOffset++) {
      final targetDate = now.add(Duration(days: dayOffset));
      final targetWeekday = targetDate.weekday - 1; // 0=Mon, ..., 6=Sun
      
      // Find all templates scheduled for this day
      final repeatedQuests = allQuests.where((q) => 
          q.isRepeating && q.repeatedDays.contains(targetWeekday)).toList();
      
      for (var originalQuest in repeatedQuests) {
        // Check if we already created this quest for this specific day
        final existsForDay = allQuests.any((q) =>
            q.title == originalQuest.title &&
            q.isDaily &&
            !q.isRepeating &&
            q.createdDate.year == targetDate.year &&
            q.createdDate.month == targetDate.month &&
            q.createdDate.day == targetDate.day &&
            q.id != originalQuest.id);
        
        if (!existsForDay) {
          // Create instance for this specific day
          final dailyQuest = Quest(
            id: '${originalQuest.id}_${targetDate.toIso8601String()}',
            title: originalQuest.title,
            description: originalQuest.description,
            type: originalQuest.type,
            rarity: originalQuest.rarity,
            zone: originalQuest.zone,
            primaryStat: originalQuest.primaryStat,
            status: QuestStatus.available,
            baseXP: originalQuest.baseXP,
            baseGold: originalQuest.baseGold,
            statRewards: originalQuest.statRewards,
            difficulty: originalQuest.difficulty,
            estimatedDuration: originalQuest.estimatedDuration,
            createdDate: targetDate,
            dueDate: targetDate.add(const Duration(days: 1)),
            isDaily: true,
            isRepeating: false,
            repeatedDays: [],
          );
          allQuests.add(dailyQuest);
          questsCreated++;
        }
      }
    }
    
    // Mark expired quests (instead of deleting them)
    _markExpiredQuests();
    
    if (questsCreated > 0) {
      _questsController.add(allQuests);
    }
    
    return questsCreated;
  }
  
  /// Mark daily quest instances as expired if past their due date
  /// Keeps them for tracking consistency instead of deleting
  void _markExpiredQuests() {
    final now = DateTime.now();
    
    for (var quest in allQuests) {
      if (quest.isDaily && 
          !quest.isRepeating &&
          !quest.isExpired &&
          quest.dueDate != null &&
          quest.dueDate!.isBefore(now) &&
          quest.status != QuestStatus.completed) {
        // Mark as expired and set status to failed
        quest.markAsExpired();
      }
    }
    
    _questsController.add(allQuests);
  }
  
  /// Set the last generation date (used when loading from storage)
  void setLastGenerationDate(DateTime? date) {
    lastGenerationDate = date;
  }


  /// Get all active quests
  List<Quest> getActiveQuests() {
    return allQuests.where((q) => q.status == QuestStatus.active).toList();
  }

  /// Get available quests for a specific zone
  List<Quest> getQuestsByZone(String zone) {
    return allQuests
        .where((q) => q.zone == zone && q.status == QuestStatus.available)
        .toList();
  }

  /// Get quest progress for a zone
  double getZoneProgress(String zone) {
    final zoneQuests = allQuests.where((q) => q.zone == zone).toList();
    if (zoneQuests.isEmpty) return 0.0;

    final completedCount =
        zoneQuests.where((q) => q.status == QuestStatus.completed).length;
    return completedCount / zoneQuests.length;
  }

  /// Get zone level (based on stat points)
  int getZoneLevel(String zone) {
    int statPoints = character.getStatByName(zone);
    return (statPoints / 10).floor() + 1;
  }

  /// Update character name
  void updateCharacterName(String newName) {
    character.name = newName;
    _characterController.add(character);
  }

  /// Check and unlock achievements
  void _checkAchievements() {
    for (var achievement in achievements) {
      if (!achievement.unlocked) {
        if (_checkAchievementCondition(achievement)) {
          achievement.unlocked = true;
          achievement.unlockedDate = DateTime.now();
          _achievementController.add(achievement);
        }
      }
    }
  }

  bool _checkAchievementCondition(Achievement achievement) {
    switch (achievement.id) {
      case 'ach_level_5':
        return character.level >= 5;
      case 'ach_level_10':
        return character.level >= 10;
      case 'ach_level_25':
        return character.level >= 25;
      case 'ach_level_50':
        return character.level >= 50;
      case 'ach_level_100':
        return character.level >= 100;
      case 'ach_3day_streak':
        return character.currentStreak >= 3;
      case 'ach_7day_streak':
        return character.currentStreak >= 7;
      case 'ach_30day_streak':
        return character.currentStreak >= 30;
      case 'ach_100day_streak':
        return character.currentStreak >= 100;
      case 'ach_10_quests':
        return character.questsCompleted >= 10;
      case 'ach_50_quests':
        return character.questsCompleted >= 50;
      case 'ach_100_quests':
        return character.questsCompleted >= 100;
      case 'ach_stat_100_body':
        return character.bodyPoints >= 100;
      case 'ach_stat_100_mind':
        return character.mindPoints >= 100;
      case 'ach_stat_100_wealth':
        return character.wealthPoints >= 100;
      case 'ach_stat_100_social':
        return character.socialPoints >= 100;
      case 'ach_stat_100_discipline':
        return character.disciplinePoints >= 100;
      case 'ach_balance_master':
        return character.bodyPoints >= 200 &&
            character.mindPoints >= 200 &&
            character.wealthPoints >= 200 &&
            character.socialPoints >= 200 &&
            character.disciplinePoints >= 200;
      default:
        return false;
    }
  }

  /// Get unlocked features at current level
  List<String> getUnlockedFeatures() {
    List<String> features = [];
    GameConfig.LEVEL_UNLOCKS.forEach((level, feature) {
      if (character.level >= level) {
        features.add(feature);
      }
    });
    return features;
  }

  void dispose() {
    _characterController.close();
    _questsController.close();
    _achievementController.close();
  }
}

/// Result of quest completion
class CompletionResult {
  final bool success;
  final String message;
  final int xpGained;
  final bool levelUp;
  final int newLevel;
  final int goldGained;
  final Map<String, int> statBonuses;

  CompletionResult({
    required this.success,
    required this.message,
    this.xpGained = 0,
    this.levelUp = false,
    this.newLevel = 1,
    this.goldGained = 0,
    this.statBonuses = const {},
  });
}
