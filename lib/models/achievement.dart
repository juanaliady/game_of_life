/// Achievement Model - Represents unlocked badges and achievements

enum AchievementCategory {
  progression,
  streaks,
  quests,
  stats,
  social,
  legendary
}

class Achievement {
  String id;
  String title;
  String description;
  String icon; // Emoji or asset path
  AchievementCategory category;
  bool unlocked;
  DateTime? unlockedDate;
  String requirement; // Human-readable requirement

  Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.category,
    this.unlocked = false,
    this.unlockedDate,
    required this.requirement,
  });

  /// Predefined achievements for the game
  static final List<Achievement> STANDARD_ACHIEVEMENTS = [
    // Progression
    Achievement(
      id: 'ach_level_5',
      title: 'Novice',
      description: 'Reach Level 5',
      icon: '🌱',
      category: AchievementCategory.progression,
      requirement: 'Reach Level 5',
    ),
    Achievement(
      id: 'ach_level_10',
      title: 'Adventurer',
      description: 'Reach Level 10',
      icon: '⚔️',
      category: AchievementCategory.progression,
      requirement: 'Reach Level 10',
    ),
    Achievement(
      id: 'ach_level_25',
      title: 'Champion',
      description: 'Reach Level 25',
      icon: '🏆',
      category: AchievementCategory.progression,
      requirement: 'Reach Level 25',
    ),
    Achievement(
      id: 'ach_level_50',
      title: 'Hero',
      description: 'Reach Level 50',
      icon: '👑',
      category: AchievementCategory.progression,
      requirement: 'Reach Level 50',
    ),
    Achievement(
      id: 'ach_level_100',
      title: 'Legend',
      description: 'Reach Level 100',
      icon: '⭐',
      category: AchievementCategory.legendary,
      requirement: 'Reach Level 100',
    ),

    // Streaks
    Achievement(
      id: 'ach_3day_streak',
      title: 'On Fire',
      description: 'Maintain a 3-day streak',
      icon: '🔥',
      category: AchievementCategory.streaks,
      requirement: 'Maintain a 3-day streak',
    ),
    Achievement(
      id: 'ach_7day_streak',
      title: 'Unstoppable',
      description: 'Maintain a 7-day streak',
      icon: '⚡',
      category: AchievementCategory.streaks,
      requirement: 'Maintain a 7-day streak',
    ),
    Achievement(
      id: 'ach_30day_streak',
      title: 'The Consistent',
      description: 'Maintain a 30-day streak',
      icon: '💎',
      category: AchievementCategory.streaks,
      requirement: 'Maintain a 30-day streak',
    ),
    Achievement(
      id: 'ach_100day_streak',
      title: 'The Immortal',
      description: 'Maintain a 100-day streak',
      icon: '✨',
      category: AchievementCategory.legendary,
      requirement: 'Maintain a 100-day streak',
    ),

    // Quests
    Achievement(
      id: 'ach_10_quests',
      title: 'Quest Taker',
      description: 'Complete 10 quests',
      icon: '📜',
      category: AchievementCategory.quests,
      requirement: 'Complete 10 quests',
    ),
    Achievement(
      id: 'ach_50_quests',
      title: 'Quest Master',
      description: 'Complete 50 quests',
      icon: '🗺️',
      category: AchievementCategory.quests,
      requirement: 'Complete 50 quests',
    ),
    Achievement(
      id: 'ach_100_quests',
      title: 'The Accomplished',
      description: 'Complete 100 quests',
      icon: '🎖️',
      category: AchievementCategory.quests,
      requirement: 'Complete 100 quests',
    ),

    // Stats
    Achievement(
      id: 'ach_stat_100_body',
      title: 'Iron Body',
      description: 'Reach 100 Body points',
      icon: '💪',
      category: AchievementCategory.stats,
      requirement: 'Reach 100 Body points',
    ),
    Achievement(
      id: 'ach_stat_100_mind',
      title: 'Wise',
      description: 'Reach 100 Mind points',
      icon: '🧩',
      category: AchievementCategory.stats,
      requirement: 'Reach 100 Mind points',
    ),
    Achievement(
      id: 'ach_stat_100_wealth',
      title: 'The Wealthy',
      description: 'Reach 100 Wealth points',
      icon: '🤑',
      category: AchievementCategory.stats,
      requirement: 'Reach 100 Wealth points',
    ),
    Achievement(
      id: 'ach_stat_100_social',
      title: 'The Connected',
      description: 'Reach 100 Social points',
      icon: '🤝',
      category: AchievementCategory.stats,
      requirement: 'Reach 100 Social points',
    ),
    Achievement(
      id: 'ach_stat_100_discipline',
      title: 'The Disciplined',
      description: 'Reach 100 Discipline points',
      icon: '🎯',
      category: AchievementCategory.stats,
      requirement: 'Reach 100 Discipline points',
    ),

    // Legendary
    Achievement(
      id: 'ach_balance_master',
      title: 'Balanced Life',
      description: 'Reach 200+ in all stats',
      icon: '☯️',
      category: AchievementCategory.legendary,
      requirement: 'Reach 200+ in all stats',
    ),
  ];

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'icon': icon,
      'category': category.toString().split('.').last,
      'unlocked': unlocked,
      'unlockedDate': unlockedDate?.toIso8601String(),
      'requirement': requirement,
    };
  }

  factory Achievement.fromJson(Map<String, dynamic> json) {
    return Achievement(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      icon: json['icon'] as String,
      category: AchievementCategory.values.firstWhere(
        (e) => e.toString().split('.').last == json['category'],
        orElse: () => AchievementCategory.progression,
      ),
      unlocked: json['unlocked'] as bool? ?? false,
      unlockedDate: json['unlockedDate'] != null
          ? DateTime.parse(json['unlockedDate'] as String)
          : null,
      requirement: json['requirement'] as String,
    );
  }
}
