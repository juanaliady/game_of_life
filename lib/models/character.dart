/// Character Model - Represents the Main Character (MC)
/// This is the player's hero in the LIFE RPG

class Character {
  String id;
  String name;
  String title; // e.g., "The Consistent", "Dragon Slayer"
  int level;
  int currentXP;
  int totalXPEarned;

  // Core Stats
  int bodyPoints; // Physical health & fitness
  int mindPoints; // Mental health & learning
  int wealthPoints; // Finance & career
  int socialPoints; // Relationships
  int disciplinePoints; // Willpower & consistency

  // Currency
  int gold; // Virtual currency from quests
  int soulPoints; // Premium currency (every 100 stat points)

  // Milestones
  int questsCompleted;
  int longestStreak; // Days
  int currentStreak; // Days
  DateTime lastQuestDate;
  List<String> unlockedAchievements;

  Character({
    required this.id,
    required this.name,
    this.title = "Novice Adventurer",
    this.level = 1,
    this.currentXP = 0,
    this.totalXPEarned = 0,
    this.bodyPoints = 10,
    this.mindPoints = 10,
    this.wealthPoints = 10,
    this.socialPoints = 10,
    this.disciplinePoints = 10,
    this.gold = 0,
    this.soulPoints = 0,
    this.questsCompleted = 0,
    this.longestStreak = 0,
    this.currentStreak = 0,
    required this.lastQuestDate,
    this.unlockedAchievements = const [],
  });

  /// Get the XP required to reach the next level
  /// Formula: 100 × N × (1.1 ^ N)
  int getXPRequiredForNextLevel() {
    return (100 * level * (1.1 * level)).toInt();
  }

  /// Get total XP needed from level 1 to current level
  int getTotalXPRequiredToLevel() {
    int total = 0;
    for (int i = 1; i < level; i++) {
      total += (100 * i * (1.1 * i)).toInt();
    }
    return total;
  }

  /// Get XP progress to next level (0-1)
  double getXPProgressToNextLevel() {
    int xpForNextLevel = getXPRequiredForNextLevel();
    return (currentXP % xpForNextLevel) / xpForNextLevel;
  }

  /// Add XP and handle level-ups
  /// Returns true if level-up occurred
  bool addXP(int xpAmount, {double disciplineMultiplier = 1.0}) {
    int actualXP = (xpAmount * disciplineMultiplier).toInt();
    currentXP += actualXP;
    totalXPEarned += actualXP;

    bool leveledUp = false;
    while (currentXP >= getXPRequiredForNextLevel()) {
      currentXP -= getXPRequiredForNextLevel();
      level++;
      leveledUp = true;
    }

    return leveledUp;
  }

  /// Add gold
  void addGold(int amount, {double wealthMultiplier = 1.0}) {
    int actualGold = (amount * wealthMultiplier).toInt();
    gold += actualGold;
  }

  /// Add stats and handle soul point generation
  /// Returns number of soul points earned
  int addStatPoints(String stat, int points) {
    int soulPointsEarned = 0;

    switch (stat) {
      case 'body':
        int oldSoulPoints = bodyPoints ~/ 100;
        bodyPoints += points;
        int newSoulPoints = bodyPoints ~/ 100;
        soulPointsEarned = newSoulPoints - oldSoulPoints;
        break;
      case 'mind':
        int oldSoulPoints = mindPoints ~/ 100;
        mindPoints += points;
        int newSoulPoints = mindPoints ~/ 100;
        soulPointsEarned = newSoulPoints - oldSoulPoints;
        break;
      case 'wealth':
        int oldSoulPoints = wealthPoints ~/ 100;
        wealthPoints += points;
        int newSoulPoints = wealthPoints ~/ 100;
        soulPointsEarned = newSoulPoints - oldSoulPoints;
        break;
      case 'social':
        int oldSoulPoints = socialPoints ~/ 100;
        socialPoints += points;
        int newSoulPoints = socialPoints ~/ 100;
        soulPointsEarned = newSoulPoints - oldSoulPoints;
        break;
      case 'discipline':
        int oldSoulPoints = disciplinePoints ~/ 100;
        disciplinePoints += points;
        int newSoulPoints = disciplinePoints ~/ 100;
        soulPointsEarned = newSoulPoints - oldSoulPoints;
        break;
    }

    soulPoints += soulPointsEarned;
    return soulPointsEarned;
  }

  /// Update streak logic
  void updateStreak(DateTime completionDate) {
    if (lastQuestDate.difference(completionDate).inDays == 1) {
      // Consecutive day
      currentStreak++;
    } else if (lastQuestDate.difference(completionDate).inDays > 1) {
      // Streak broken
      if (currentStreak > longestStreak) {
        longestStreak = currentStreak;
      }
      currentStreak = 1;
    }
    lastQuestDate = completionDate;
  }

  /// Get streak multiplier (XP bonus)
  /// 3 days = 1.5x, 7 days = 2x, 30 days = 3x
  double getStreakMultiplier() {
    if (currentStreak >= 30) return 3.0;
    if (currentStreak >= 7) return 2.0;
    if (currentStreak >= 3) return 1.5;
    return 1.0;
  }

  /// Get discipline multiplier for XP
  double getDisciplineMultiplier() {
    return 1.0 + (disciplinePoints * 0.05) / 100;
  }

  /// Get wealth multiplier for gold
  double getWealthMultiplier() {
    return 1.0 + (wealthPoints * 0.1) / 100;
  }

  /// Check if unlocked a level milestone
  bool hasUnlockedFeature(int level) {
    return this.level >= level;
  }

  /// Get all core stats as a map
  Map<String, int> getStatMap() {
    return {
      'body': bodyPoints,
      'mind': mindPoints,
      'wealth': wealthPoints,
      'social': socialPoints,
      'discipline': disciplinePoints,
    };
  }

  /// Get stat by name
  int getStatByName(String statName) {
    switch (statName.toLowerCase()) {
      case 'body':
        return bodyPoints;
      case 'mind':
        return mindPoints;
      case 'wealth':
        return wealthPoints;
      case 'social':
        return socialPoints;
      case 'discipline':
        return disciplinePoints;
      default:
        return 0;
    }
  }

  /// Serialize to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'title': title,
      'level': level,
      'currentXP': currentXP,
      'totalXPEarned': totalXPEarned,
      'bodyPoints': bodyPoints,
      'mindPoints': mindPoints,
      'wealthPoints': wealthPoints,
      'socialPoints': socialPoints,
      'disciplinePoints': disciplinePoints,
      'gold': gold,
      'soulPoints': soulPoints,
      'questsCompleted': questsCompleted,
      'longestStreak': longestStreak,
      'currentStreak': currentStreak,
      'lastQuestDate': lastQuestDate.toIso8601String(),
      'unlockedAchievements': unlockedAchievements,
    };
  }

  /// Deserialize from JSON
  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'] as String,
      name: json['name'] as String,
      title: json['title'] as String? ?? "Novice Adventurer",
      level: json['level'] as int? ?? 1,
      currentXP: json['currentXP'] as int? ?? 0,
      totalXPEarned: json['totalXPEarned'] as int? ?? 0,
      bodyPoints: json['bodyPoints'] as int? ?? 10,
      mindPoints: json['mindPoints'] as int? ?? 10,
      wealthPoints: json['wealthPoints'] as int? ?? 10,
      socialPoints: json['socialPoints'] as int? ?? 10,
      disciplinePoints: json['disciplinePoints'] as int? ?? 10,
      gold: json['gold'] as int? ?? 0,
      soulPoints: json['soulPoints'] as int? ?? 0,
      questsCompleted: json['questsCompleted'] as int? ?? 0,
      longestStreak: json['longestStreak'] as int? ?? 0,
      currentStreak: json['currentStreak'] as int? ?? 0,
      lastQuestDate: DateTime.parse(json['lastQuestDate'] as String),
      unlockedAchievements:
          List<String>.from(json['unlockedAchievements'] as List? ?? []),
    );
  }
}
