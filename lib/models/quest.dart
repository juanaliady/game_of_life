/// Quest Model - Represents a mission/task the character can undertake

enum QuestRarity { common, uncommon, rare, epic, legendary }

enum QuestType { daily, weekly, habit, boss }

enum QuestStatus { available, active, completed, failed, abandoned }

class Quest {
  String id;
  String title;
  String description;
  QuestType type;
  QuestRarity rarity;
  QuestStatus status;

  /// The life domain this quest belongs to
  /// Values: 'body', 'mind', 'wealth', 'social', 'discipline'
  String zone;

  /// Which primary stat this quest rewards
  String primaryStat;

  /// Rewards
  int baseXP;
  int baseGold; // Optional gold reward
  Map<String, int> statRewards; // e.g., {'body': 15, 'discipline': 10}

  /// Difficulty (1-5 stars)
  int difficulty;

  /// Duration in minutes
  int estimatedDuration;

  /// Progress tracking
  double progressPercentage; // 0.0 to 1.0
  DateTime createdDate;
  DateTime? dueDate;
  DateTime? completionDate;

  /// Streak metadata
  bool isDaily;
  bool isRepeating;
  List<int> repeatedDays; // 0=Monday, 1=Tuesday, ..., 6=Sunday
  List<DateTime> completionHistory;
  
  /// Track if quest has expired (past due date)
  bool isExpired; // Set to true when dueDate passes without completion

  /// Boss mission specific
  List<QuestMilestone>? milestones;
  String? bossName;

  Quest({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.rarity,
    required this.zone,
    required this.primaryStat,
    this.status = QuestStatus.available,
    this.baseXP = 100,
    this.baseGold = 0,
    this.statRewards = const {},
    this.difficulty = 1,
    this.estimatedDuration = 30,
    this.progressPercentage = 0.0,
    required this.createdDate,
    this.dueDate,
    this.completionDate,
    this.isDaily = false,
    this.isRepeating = false,
    this.repeatedDays = const [],
    this.completionHistory = const [],
    this.isExpired = false,
    this.milestones,
    this.bossName,
  });

  /// Get XP reward with rarity multiplier
  int getXPReward() {
    double rarityMultiplier = _getRarityXPMultiplier();
    return (baseXP * rarityMultiplier).toInt();
  }

  /// Get rarity color as hex string
  String getRarityColor() {
    switch (rarity) {
      case QuestRarity.common:
        return '#808080'; // Gray
      case QuestRarity.uncommon:
        return '#22C55E'; // Green
      case QuestRarity.rare:
        return '#3B82F6'; // Blue
      case QuestRarity.epic:
        return '#A855F7'; // Purple
      case QuestRarity.legendary:
        return '#FBBF24'; // Gold
    }
  }

  /// Get rarity emoji
  String getRarityEmoji() {
    switch (rarity) {
      case QuestRarity.common:
        return '⚪';
      case QuestRarity.uncommon:
        return '🟢';
      case QuestRarity.rare:
        return '🔵';
      case QuestRarity.epic:
        return '🟣';
      case QuestRarity.legendary:
        return '🟡';
    }
  }

  /// Get difficulty stars
  String getDifficultyStars() {
    return '⭐' * difficulty;
  }

  /// Mark quest as active
  void activate() {
    status = QuestStatus.active;
  }

  /// Complete the quest
  void complete() {
    status = QuestStatus.completed;
    completionDate = DateTime.now();
    progressPercentage = 1.0;
    completionHistory = [...completionHistory, DateTime.now()];

    if (isDaily && isRepeating) {
      // Reset for next day if it's a repeating daily
      status = QuestStatus.available;
      progressPercentage = 0.0;
      completionDate = null;
    }
  }

  /// Update progress (0.0 to 1.0)
  void updateProgress(double percentage) {
    progressPercentage = percentage.clamp(0.0, 1.0);
    if (progressPercentage >= 1.0) {
      complete();
    }
  }

  /// Mark quest as expired (past due date)
  void markAsExpired() {
    isExpired = true;
    if (status != QuestStatus.completed) {
      status = QuestStatus.failed;
    }
  }

  /// Mark expired quest as completed anyway
  void completeExpired() {
    status = QuestStatus.completed;
    completionDate = DateTime.now();
    progressPercentage = 1.0;
    completionHistory = [...completionHistory, DateTime.now()];
    isExpired = false;
  }

  /// Keep expired quest as failed
  void keepAsFailed() {
    status = QuestStatus.failed;
    isExpired = true;
  }

  /// Fail the quest
  void fail() {
    status = QuestStatus.failed;
    if (isDaily && isRepeating) {
      // Reset for next day
      status = QuestStatus.available;
      progressPercentage = 0.0;
    }
  }

  /// Check if quest is overdue
  bool isOverdue() {
    if (dueDate == null) return false;
    return DateTime.now().isAfter(dueDate!) && status != QuestStatus.completed;
  }

  /// Get zone emoji
  String getZoneEmoji() {
    switch (zone.toLowerCase()) {
      case 'body':
        return '🏋️';
      case 'mind':
        return '🧠';
      case 'wealth':
        return '💰';
      case 'social':
        return '👥';
      case 'discipline':
        return '⚡';
      default:
        return '🎯';
    }
  }

  double _getRarityXPMultiplier() {
    switch (rarity) {
      case QuestRarity.common:
        return 1.0;
      case QuestRarity.uncommon:
        return 1.5;
      case QuestRarity.rare:
        return 2.0;
      case QuestRarity.epic:
        return 2.5;
      case QuestRarity.legendary:
        return 3.0;
    }
  }

  /// Serialize to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'type': type.toString().split('.').last,
      'rarity': rarity.toString().split('.').last,
      'status': status.toString().split('.').last,
      'zone': zone,
      'primaryStat': primaryStat,
      'baseXP': baseXP,
      'baseGold': baseGold,
      'statRewards': statRewards,
      'difficulty': difficulty,
      'estimatedDuration': estimatedDuration,
      'progressPercentage': progressPercentage,
      'createdDate': createdDate.toIso8601String(),
      'dueDate': dueDate?.toIso8601String(),
      'completionDate': completionDate?.toIso8601String(),
      'isDaily': isDaily,
      'isRepeating': isRepeating,
      'repeatedDays': repeatedDays,
      'completionHistory':
          completionHistory.map((d) => d.toIso8601String()).toList(),
      'isExpired': isExpired,
      'milestones': milestones?.map((m) => m.toJson()).toList(),
      'bossName': bossName,
    };
  }

  /// Deserialize from JSON
  factory Quest.fromJson(Map<String, dynamic> json) {
    return Quest(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      type: QuestType.values.firstWhere(
        (e) => e.toString().split('.').last == json['type'],
        orElse: () => QuestType.daily,
      ),
      rarity: QuestRarity.values.firstWhere(
        (e) => e.toString().split('.').last == json['rarity'],
        orElse: () => QuestRarity.common,
      ),
      zone: json['zone'] as String,
      primaryStat: json['primaryStat'] as String,
      status: QuestStatus.values.firstWhere(
        (e) => e.toString().split('.').last == json['status'],
        orElse: () => QuestStatus.available,
      ),
      baseXP: json['baseXP'] as int? ?? 100,
      baseGold: json['baseGold'] as int? ?? 0,
      statRewards: Map<String, int>.from(json['statRewards'] as Map? ?? {}),
      difficulty: json['difficulty'] as int? ?? 1,
      estimatedDuration: json['estimatedDuration'] as int? ?? 30,
      progressPercentage: json['progressPercentage'] as double? ?? 0.0,
      createdDate: DateTime.parse(json['createdDate'] as String),
      dueDate: json['dueDate'] != null
          ? DateTime.parse(json['dueDate'] as String)
          : null,
      completionDate: json['completionDate'] != null
          ? DateTime.parse(json['completionDate'] as String)
          : null,
      isDaily: json['isDaily'] as bool? ?? false,
      isRepeating: json['isRepeating'] as bool? ?? false,
      repeatedDays: (json['repeatedDays'] as List? ?? [])
          .map((d) => d as int)
          .toList(),
      completionHistory: (json['completionHistory'] as List? ?? [])
          .map((d) => DateTime.parse(d as String))
          .toList(),
      isExpired: json['isExpired'] as bool? ?? false,
      milestones: (json['milestones'] as List? ?? [])
          .map((m) => QuestMilestone.fromJson(m as Map<String, dynamic>))
          .toList(),
      bossName: json['bossName'] as String?,
    );
  }
}

/// Milestone for boss missions
class QuestMilestone {
  String id;
  String title;
  double targetPercentage; // e.g., 0.25 for 25% completion
  bool completed;
  int xpReward;

  QuestMilestone({
    required this.id,
    required this.title,
    required this.targetPercentage,
    this.completed = false,
    required this.xpReward,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'targetPercentage': targetPercentage,
      'completed': completed,
      'xpReward': xpReward,
    };
  }

  factory QuestMilestone.fromJson(Map<String, dynamic> json) {
    return QuestMilestone(
      id: json['id'] as String,
      title: json['title'] as String,
      targetPercentage: json['targetPercentage'] as double,
      completed: json['completed'] as bool? ?? false,
      xpReward: json['xpReward'] as int,
    );
  }
}
