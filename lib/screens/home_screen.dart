/// Home Screen - Character overview and quick actions
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/game_service.dart';
import '../config/game_config.dart';
import '../widgets/game_bars.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: Provider.of<GameService>(context).characterStream,
      builder: (context, snapshot) {
        final gameService = Provider.of<GameService>(context);
        final character = gameService.character;

        return Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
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
              // Quick Quest Summary
              _buildQuestSummary(context, gameService),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCharacterCard(BuildContext context, dynamic character) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFBBF24), Color(0xFFF59E0B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFBBF24).withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            character.name,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Level ${character.level}',
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          LevelDisplay(
            level: character.level,
            xpProgress:
                (character.currentXP / character.getXPRequiredForNextLevel())
                    .clamp(0.0, 1.0),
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
          final maxValue = 200;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: StatBar(
              statName: stat,
              currentValue: value,
              maxValue: maxValue,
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
                _buildQuestionCount(
                  '📋',
                  'Total',
                  gameService.allQuests.length.toString(),
                ),
                const SizedBox(width: 16),
                _buildQuestionCount(
                  '⏳',
                  'Active',
                  activeQuests.length.toString(),
                ),
                const SizedBox(width: 16),
                _buildQuestionCount(
                  '✅',
                  'Completed',
                  completedQuests.length.toString(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionCount(String emoji, String label, String count) {
    return Expanded(
      child: Column(
        children: [
          Text(
            emoji,
            style: const TextStyle(fontSize: 24),
          ),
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
