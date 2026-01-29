/// Game constants and configuration

class GameConfig {
  /// XP Progression
  static const int BASE_XP_PER_LEVEL = 100;
  static const double XP_MULTIPLIER = 1.1;

  /// Level milestones and unlocks
  static const Map<int, String> LEVEL_UNLOCKS = {
    1: 'Profile Screen',
    5: 'Streak Tracker',
    10: 'Advanced Stats',
    15: 'Zone Selection',
    20: 'Boss Missions',
    25: 'Character Customization',
    30: 'Achievement System',
    50: 'Perks System',
    100: 'Legend Status',
  };

  /// Stat names and colors
  static const List<String> STAT_NAMES = [
    'body',
    'mind',
    'wealth',
    'social',
    'discipline'
  ];

  static const Map<String, String> STAT_EMOJIS = {
    'body': '🔴',
    'mind': '🧠',
    'wealth': '💰',
    'social': '👥',
    'discipline': '⚡',
  };

  static const Map<String, String> STAT_COLORS = {
    'body': '#EF4444', // Red
    'mind': '#3B82F6', // Blue
    'wealth': '#FBBF24', // Gold
    'social': '#06B6D4', // Cyan
    'discipline': '#A855F7', // Purple
  };

  /// Zone names
  static const List<String> ZONE_NAMES = [
    'body',
    'mind',
    'wealth',
    'social',
    'discipline'
  ];

  static const Map<String, String> ZONE_TITLES = {
    'body': 'The Body Realm',
    'mind': 'The Mind Citadel',
    'wealth': 'The Wealth Guild',
    'social': 'The Social Nexus',
    'discipline': 'The Discipline Nexus',
  };

  static const Map<String, String> ZONE_DESCRIPTIONS = {
    'body':
        'Master your physical form. Fitness, nutrition, and vitality await.',
    'mind': 'Expand your consciousness. Study, meditate, and create.',
    'wealth': 'Build your fortune. Work, invest, and prosper.',
    'social': 'Strengthen connections. Bond, network, and celebrate.',
    'discipline':
        'Master consistency. Maintain streaks and reach legendary status.',
  };

  static const Map<String, String> ZONE_EMOJIS = {
    'body': '🏋️',
    'mind': '🧠',
    'wealth': '💰',
    'social': '👥',
    'discipline': '⚡',
  };

  /// Streak multipliers
  static const Map<int, double> STREAK_MULTIPLIERS = {
    1: 1.0,
    3: 1.5,
    7: 2.0,
    14: 2.25,
    30: 3.0,
  };

  /// Quest base rewards by rarity
  static const Map<String, int> RARITY_XP_MULTIPLIERS = {
    'common': 1,
    'uncommon': 2,
    'rare': 2,
    'epic': 3,
    'legendary': 3,
  };

  /// Default stat values for new characters
  static const int DEFAULT_STAT_VALUE = 10;

  /// Soul point generation (per 100 stat points)
  static const int STAT_POINTS_PER_SOUL = 100;

  /// Discipline multiplier formula: 1.0 + (discipline * 0.05) / 100
  static const double DISCIPLINE_MULTIPLIER_BASE = 1.0;
  static const double DISCIPLINE_MULTIPLIER_FACTOR = 0.05;

  /// Wealth multiplier formula: 1.0 + (wealth * 0.1) / 100
  static const double WEALTH_MULTIPLIER_BASE = 1.0;
  static const double WEALTH_MULTIPLIER_FACTOR = 0.1;
}
