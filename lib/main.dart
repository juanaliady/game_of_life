import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'services/game_service.dart';
import 'services/storage_service.dart';
import 'config/game_config.dart';
import 'screens/quest_screen.dart';
import 'widgets/game_bars.dart';

void main() async {
  // Initialize Hive
  await Hive.initFlutter();

  // Create storage service and initialize it
  final storageService = StorageService();
  await storageService.initialize();

  // Load saved data or create new
  final gameService = GameService();
  final savedCharacter = storageService.loadCharacter();
  if (savedCharacter != null) {
    gameService.character = savedCharacter;
  }

  final savedQuests = storageService.loadQuests();
  if (savedQuests.isNotEmpty) {
    gameService.allQuests = savedQuests;
  }

  final savedAchievements = storageService.loadAchievements();
  gameService.achievements = savedAchievements;

  // Load last generation date
  final lastGenDate = storageService.loadLastGenerationDate();
  gameService.setLastGenerationDate(lastGenDate);

  // Generate repeated quests for today and tomorrow (max 2 days)
  final questsCreated = gameService.generateRepeatedQuestsForToday();
  if (questsCreated > 0) {
    // Save generation date for next time
    await storageService.saveLastGenerationDate(DateTime.now());
    // Save generated quests
    await storageService.saveQuests(gameService.allQuests);
  }

  runApp(LifeRPGApp(
    gameService: gameService,
    storageService: storageService,
  ));
}

class LifeRPGApp extends StatelessWidget {
  final GameService gameService;
  final StorageService storageService;

  const LifeRPGApp({
    Key? key,
    required this.gameService,
    required this.storageService,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<GameService>.value(value: gameService),
        Provider<StorageService>.value(value: storageService),
      ],
      child: MaterialApp(
        title: 'LIFE RPG',
        debugShowCheckedModeBanner: false,
        theme: _buildGameTheme(),
        home: const MainScreen(),
      ),
    );
  }

  ThemeData _buildGameTheme() {
    const Color primaryColor = Color(0xFFFBBF24); // Amber
    const Color backgroundColor = Color(0xFF111827); // Dark purple
    const Color surfaceColor = Color(0xFF1F2937); // Medium purple

    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: Brightness.dark,
        primary: primaryColor,
        background: backgroundColor,
        surface: surfaceColor,
      ),
      scaffoldBackgroundColor: backgroundColor,
      cardColor: surfaceColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      textTheme: const TextTheme(
        displaySmall: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        titleLarge: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        titleMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: Colors.white,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: Colors.white,
        ),
        labelSmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: Colors.white70,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: primaryColor.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: backgroundColor,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

/// Main Screen with Navigation
class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LIFE RPG'),
        elevation: 0,
      ),
      body: _buildScreen(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: 'Quests',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildScreen(int index) {
    switch (index) {
      case 0:
        return const HomeScreenContent();
      case 1:
        return const QuestScreen();
      case 2:
        return const ProfileScreenContent();
      default:
        return const HomeScreenContent();
    }
  }
}

/// Home Screen Content
class HomeScreenContent extends StatelessWidget {
  const HomeScreenContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: Provider.of<GameService>(context).characterStream,
      initialData: Provider.of<GameService>(context).character,
      builder: (context, snapshot) {
        final gameService = Provider.of<GameService>(context);
        final character = gameService.character;

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Character Card
            _buildCharacterCard(context, character),
            const SizedBox(height: 24),
            // Quick Stats
            _buildStatsSection(context, character),
            const SizedBox(height: 24),
            // Streak and Gold
            _buildStreakAndGold(character),
            const SizedBox(height: 24),
            // Quest Summary
            _buildQuestSummary(context, gameService),
          ],
        );
      },
    );
  }

  Widget _buildCharacterCard(BuildContext context, dynamic character) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.amber.shade700, Colors.amber.shade400],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.amber.withOpacity(0.4),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    character.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Level ${character.level}',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '⭐ ${character.totalXPEarned}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value:
                  (character.currentXP / character.getXPRequiredForNextLevel())
                      .clamp(0.0, 1.0),
              minHeight: 10,
              backgroundColor: Colors.white.withOpacity(0.3),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${character.currentXP} / ${character.getXPRequiredForNextLevel()} XP',
            style: const TextStyle(
              fontSize: 12,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection(BuildContext context, dynamic character) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Core Stats',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        ...GameConfig.STAT_NAMES.map((stat) {
          final value = character.getStatByName(stat);
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: StatBar(
              statName: stat,
              currentValue: value,
              maxValue: 200,
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildStreakAndGold(dynamic character) {
    return Row(
      children: [
        Expanded(
          child: StreakDisplay(
            currentStreak: character.currentStreak,
            longestStreak: character.longestStreak,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Card(
            color: const Color(0xFF1F2937),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    'Gold',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '💰 ${character.gold}',
                    style: const TextStyle(
                      color: Color(0xFFFBBF24),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuestSummary(BuildContext context, GameService gameService) {
    final activeQuests = gameService.allQuests
        .where((q) => q.status.toString() != 'QuestStatus.completed')
        .toList();
    final completedQuests = gameService.allQuests
        .where((q) => q.status.toString() == 'QuestStatus.completed')
        .toList();

    return Card(
      color: const Color(0xFF1F2937),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quest Summary',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildQuestCount(
                    '📋', 'Total', gameService.allQuests.length.toString()),
                const SizedBox(width: 16),
                _buildQuestCount('⏳', 'Active', activeQuests.length.toString()),
                const SizedBox(width: 16),
                _buildQuestCount(
                    '✅', 'Completed', completedQuests.length.toString()),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestCount(String emoji, String label, String count) {
    return Expanded(
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 10),
          ),
          Text(
            count,
            style: const TextStyle(
              color: Color(0xFFFBBF24),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

/// Profile Screen Content
class ProfileScreenContent extends StatelessWidget {
  const ProfileScreenContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final gameService = Provider.of<GameService>(context);
    final character = gameService.character;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Character Profile',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 16),
        Card(
          color: const Color(0xFF1F2937),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildStatRow('Name', character.name),
                _buildStatRow('Level', character.level.toString()),
                _buildStatRow(
                    'Total XP Earned', character.totalXPEarned.toString()),
                _buildStatRow(
                    'Quests Completed', character.questsCompleted.toString()),
                _buildStatRow(
                    'Current Streak', '${character.currentStreak} days'),
                _buildStatRow(
                    'Longest Streak', '${character.longestStreak} days'),
                _buildStatRow('Gold', '💰 ${character.gold}'),
                _buildStatRow('Soul Points', '${character.soulPoints}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Achievements',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        ...gameService.achievements.where((a) => a.unlocked).map((achievement) {
          return Card(
            color: const Color(0xFF1F2937),
            margin: const EdgeInsets.only(bottom: 8),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    achievement.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    achievement.description,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFFFBBF24),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
