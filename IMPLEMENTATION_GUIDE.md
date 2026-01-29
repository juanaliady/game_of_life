# LIFE RPG - Development Implementation Guide

## 📋 Quick Start

This guide outlines how to build out the LIFE RPG application from the foundation that's been created.

---

## 🎯 Architecture Overview

### Project Structure
```
lib/
├── main.dart                          # App entry point
├── models/
│   ├── character.dart                 # Character stats & progression
│   ├── quest.dart                     # Quest system
│   ├── achievement.dart               # Achievement tracking
│   └── index.dart                     # Model exports
├── screens/
│   ├── home_screen.dart               # Home/Hub (partially done in main.dart)
│   ├── quest_log_screen.dart          # Quest management
│   ├── profile_screen.dart            # Character profile
│   ├── zone_map_screen.dart           # Zone selection
│   ├── quest_detail_screen.dart       # Quest details
│   └── achievement_screen.dart        # Achievement view
├── widgets/
│   ├── game_bars.dart                 # XP/Stat bars ✅
│   ├── quest_card.dart                # Quest card component
│   ├── reward_popup.dart              # Reward notification
│   ├── character_card.dart            # Character display
│   ├── stat_panel.dart                # Stat display grid
│   └── achievement_badge.dart         # Achievement display
├── services/
│   ├── game_service.dart              # Core game logic ✅
│   ├── storage_service.dart           # Data persistence (Hive)
│   ├── audio_service.dart             # Sound effects
│   └── analytics_service.dart         # Event tracking
├── config/
│   ├── game_config.dart               # Constants ✅
│   ├── theme_config.dart              # Color/style constants
│   └── localization.dart              # String resources
└── utils/
    ├── extensions.dart                # Utility extensions
    ├── formatters.dart                # Number/date formatting
    └── validators.dart                # Input validation
```

---

## 🚀 Implementation Phases

### Phase 1: Foundation (Current Status)
- ✅ Models created (Character, Quest, Achievement)
- ✅ Game service with core logic
- ✅ Game configuration constants
- ✅ XP/Stat bar widgets
- ✅ Main app entry point with basic home screen
- ⏳ **Next**: Data persistence + Additional screens

### Phase 2: Core UI Screens
1. **Extract Home Screen** (separate from main.dart)
2. **Quest Log Screen**
3. **Profile Screen**
4. **Zone Map Screen**
5. **Achievement Screen**

### Phase 3: Advanced Features
1. Quest detail view
2. Reward popups with animations
3. Perk system
4. Cosmetics/customization
5. Leaderboards

### Phase 4: Polish
1. Sound effects
2. Advanced animations
3. Analytics
4. Cloud sync
5. Social features

---

## 📝 Step-by-Step Implementation

### STEP 1: Set Up Data Persistence

Create `lib/services/storage_service.dart`:

```dart
import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/index.dart';

class StorageService {
  static const String CHARACTER_BOX = 'character';
  static const String QUESTS_BOX = 'quests';
  static const String ACHIEVEMENTS_BOX = 'achievements';

  late Box<String> _characterBox;
  late Box<String> _questsBox;
  late Box<String> _achievementsBox;

  /// Initialize Hive and open boxes
  Future<void> initialize() async {
    await Hive.initFlutter();
    _characterBox = await Hive.openBox<String>(CHARACTER_BOX);
    _questsBox = await Hive.openBox<String>(QUESTS_BOX);
    _achievementsBox = await Hive.openBox<String>(ACHIEVEMENTS_BOX);
  }

  /// Save character
  Future<void> saveCharacter(Character character) async {
    await _characterBox.put('player', jsonEncode(character.toJson()));
  }

  /// Load character
  Character? loadCharacter() {
    final data = _characterBox.get('player');
    if (data == null) return null;
    return Character.fromJson(jsonDecode(data));
  }

  /// Save quests
  Future<void> saveQuests(List<Quest> quests) async {
    final jsonList = quests.map((q) => jsonEncode(q.toJson())).toList();
    await _questsBox.clear();
    for (int i = 0; i < jsonList.length; i++) {
      await _questsBox.put('quest_$i', jsonList[i]);
    }
  }

  /// Load quests
  List<Quest> loadQuests() {
    final quests = <Quest>[];
    for (final value in _questsBox.values) {
      quests.add(Quest.fromJson(jsonDecode(value)));
    }
    return quests;
  }

  /// Save achievements
  Future<void> saveAchievements(List<Achievement> achievements) async {
    final jsonList = achievements.map((a) => jsonEncode(a.toJson())).toList();
    await _achievementsBox.clear();
    for (int i = 0; i < jsonList.length; i++) {
      await _achievementsBox.put('achievement_$i', jsonList[i]);
    }
  }

  /// Load achievements
  List<Achievement> loadAchievements() {
    final achievements = <Achievement>[];
    for (final value in _achievementsBox.values) {
      achievements.add(Achievement.fromJson(jsonDecode(value)));
    }
    return achievements;
  }

  /// Clear all data
  Future<void> clearAll() async {
    await _characterBox.clear();
    await _questsBox.clear();
    await _achievementsBox.clear();
  }
}
```

Update `main.dart` to initialize storage:

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storageService = StorageService();
  await storageService.initialize();
  runApp(LifeRPGApp(storageService: storageService));
}
```

---

### STEP 2: Create Screen Files

#### `lib/screens/home_screen.dart`
Extract the home screen from `main.dart` and refactor into a dedicated screen file.

#### `lib/screens/quest_log_screen.dart`

```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/game_service.dart';
import '../models/quest.dart';

class QuestLogScreen extends StatefulWidget {
  const QuestLogScreen({Key? key}) : super(key: key);

  @override
  State<QuestLogScreen> createState() => _QuestLogScreenState();
}

class _QuestLogScreenState extends State<QuestLogScreen> {
  QuestType _selectedType = QuestType.daily;

  @override
  Widget build(BuildContext context) {
    final gameService = Provider.of<GameService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('📜 QUEST LOG'),
      ),
      body: Column(
        children: [
          // Tab navigation
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(8),
            child: Row(
              children: QuestType.values.map((type) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(type.toString().split('.').last.toUpperCase()),
                    selected: _selectedType == type,
                    onSelected: (selected) {
                      setState(() {
                        _selectedType = type;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          // Quest list
          Expanded(
            child: StreamBuilder<List<Quest>>(
              stream: gameService.questsStream,
              initialData: gameService.allQuests,
              builder: (context, snapshot) {
                final quests = snapshot.data ?? [];
                final filteredQuests =
                    quests.where((q) => q.type == _selectedType).toList();

                if (filteredQuests.isEmpty) {
                  return Center(
                    child: Text(
                      'No ${_selectedType.toString().split('.').last} quests',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: filteredQuests.length,
                  itemBuilder: (context, index) {
                    final quest = filteredQuests[index];
                    return _buildQuestCard(context, quest, gameService);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestCard(
      BuildContext context, Quest quest, GameService gameService) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    quest.title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Color(int.parse(
                        quest.getRarityColor().replaceFirst('#', '0xff'))),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '${quest.getDifficultyStars()}',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: quest.progressPercentage,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${quest.getXPReward()} XP',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Colors.amber,
                      ),
                ),
                ElevatedButton(
                  onPressed: () {
                    // TODO: Complete quest
                    final result = gameService.completeQuest(quest.id);
                    if (result.success) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Quest completed!')),
                      );
                    }
                  },
                  child: const Text('Complete'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
```

#### `lib/screens/profile_screen.dart`

```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/game_service.dart';
import '../config/game_config.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final gameService = Provider.of<GameService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('👤 PROFILE'),
      ),
      body: StreamBuilder(
        stream: gameService.characterStream,
        initialData: gameService.character,
        builder: (context, snapshot) {
          final character = snapshot.data;
          if (character == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Character header
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.amber.shade700, Colors.amber.shade400],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 40,
                        child: Text('👤', style: TextStyle(fontSize: 40)),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        character.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        character.title,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Stats breakdown
                Text(
                  'CORE STATS',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                ...GameConfig.STAT_NAMES.map((stat) {
                  final value = character.getStatByName(stat);
                  final emoji = GameConfig.STAT_EMOJIS[stat];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('$emoji ${stat.toUpperCase()}'),
                        Text(
                          '$value pts',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.amber,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                const SizedBox(height: 24),

                // Lifetime stats
                Text(
                  'LIFETIME STATS',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                _buildStatRow('Quests Completed', '${character.questsCompleted}'),
                _buildStatRow('Current Streak', '${character.currentStreak} days'),
                _buildStatRow('Longest Streak', '${character.longestStreak} days'),
                _buildStatRow('Total Gold', '\$${character.gold}'),
                _buildStatRow('Soul Points', '${character.soulPoints}'),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
```

---

### STEP 3: Create Reusable Widget Components

#### `lib/widgets/quest_card.dart`

```dart
import 'package:flutter/material.dart';
import '../models/quest.dart';

class QuestCard extends StatelessWidget {
  final Quest quest;
  final VoidCallback onComplete;
  final VoidCallback onTap;

  const QuestCard({
    Key? key,
    required this.quest,
    required this.onComplete,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(
              color: Color(int.parse(
                  quest.getRarityColor().replaceFirst('#', '0xff'))),
              width: 4,
            ),
          ),
          color: Colors.grey.shade900,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    '${quest.getZoneEmoji()} ${quest.title}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                Text(
                  quest.getRarityEmoji(),
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: quest.progressPercentage,
                minHeight: 6,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '+${quest.getXPReward()} XP',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Colors.amber,
                      ),
                ),
                ElevatedButton(
                  onPressed: onComplete,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                  ),
                  child: const Text('Complete'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
```

---

### STEP 4: Update main.dart for Navigation

Refactor `main.dart` to set up proper navigation:

```dart
class _LifeRPGAppState extends State<LifeRPGApp> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: [
        const HomeScreen(),
        const QuestLogScreen(),
        const ZoneMapScreen(),
        const ProfileScreen(),
      ][_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Quests'),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Zones'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
```

---

## 📊 Testing the Foundation

### Unit Testing Models

Create `test/models/character_test.dart`:

```dart
import 'package:test/test.dart';
import 'package:game_of_life/models/character.dart';

void main() {
  group('Character Tests', () {
    late Character character;

    setUp(() {
      character = Character(
        id: 'test_001',
        name: 'TestChar',
        lastQuestDate: DateTime.now(),
      );
    });

    test('XP calculation for next level', () {
      int xpRequired = character.getXPRequiredForNextLevel();
      expect(xpRequired, equals(110)); // Level 1 to 2
    });

    test('Adding XP increases currentXP', () {
      character.addXP(50);
      expect(character.currentXP, equals(50));
    });

    test('Level up when XP threshold reached', () {
      bool leveledUp = character.addXP(110);
      expect(leveledUp, isTrue);
      expect(character.level, equals(2));
    });

    test('Stat multipliers calculated correctly', () {
      character.disciplinePoints = 100;
      double multiplier = character.getDisciplineMultiplier();
      expect(multiplier, closeTo(1.05, 0.01));
    });
  });
}
```

---

## 🎮 Testing Quest System

Create sample quests and test completion:

```dart
void _initializeTestQuests(GameService gameService) {
  gameService.createQuest(Quest(
    id: 'quest_001',
    title: 'Complete 30-min Workout',
    description: 'Get active and boost your body stats',
    type: QuestType.daily,
    rarity: QuestRarity.uncommon,
    zone: 'body',
    primaryStat: 'body',
    baseXP: 150,
    baseGold: 25,
    statRewards: {'body': 15, 'discipline': 5},
    difficulty: 2,
    estimatedDuration: 30,
    createdDate: DateTime.now(),
    isDaily: true,
    isRepeating: true,
  ));

  gameService.createQuest(Quest(
    id: 'quest_002',
    title: 'Study for 1 hour',
    description: 'Dedicate time to learning',
    type: QuestType.daily,
    rarity: QuestRarity.common,
    zone: 'mind',
    primaryStat: 'mind',
    baseXP: 100,
    baseGold: 0,
    statRewards: {'mind': 10},
    difficulty: 1,
    estimatedDuration: 60,
    createdDate: DateTime.now(),
    isDaily: true,
    isRepeating: true,
  ));
}
```

---

## 📱 Next Development Priorities

1. **Implement Storage Service** (Hive persistence)
2. **Extract & Complete Home Screen**
3. **Build Quest Log Screen** (fully functional)
4. **Create Profile Screen** (display character stats)
5. **Build Zone Map Screen** (zone selection & details)
6. **Add Quest Cards & Animations**
7. **Implement Reward Popups**
8. **Add Audio Feedback**
9. **Polish UI with Animations**
10. **Add Settings & Customization**

---

## 🔗 Dependency Management

All required dependencies are in `pubspec.yaml`. Install with:

```bash
flutter pub get
```

For code generation (Hive adapters):

```bash
flutter pub run build_runner build
```

---

## 🎯 Success Metrics

- ✅ Character stats calculate correctly
- ✅ XP progression follows formula
- ✅ Streaks detected and multipliers applied
- ✅ Quests display with proper rarity colors
- ✅ Data persists across app sessions
- ✅ All screens are responsive
- ✅ Animations feel smooth (60fps+)
- ✅ Achievement checks work correctly

---

This implementation guide provides a clear roadmap for building out the complete LIFE RPG application. Follow each step systematically, test as you go, and keep the game-first design philosophy in mind!
