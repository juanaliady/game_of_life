/// Quest Creation & List Screen
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../models/quest.dart';
import '../services/game_service.dart';
import '../services/storage_service.dart';
import '../config/game_config.dart';

class QuestScreen extends StatefulWidget {
  const QuestScreen({Key? key}) : super(key: key);

  @override
  State<QuestScreen> createState() => _QuestScreenState();
}

class _QuestScreenState extends State<QuestScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  String _selectedZone = 'body';
  String _selectedRarity = 'common';
  int _baseXP = 50;
  int _baseGold = 10;
  bool _isRepeated = false;
  List<int> _selectedDays = []; // 0=Mon, 1=Tue, ..., 6=Sun

  final List<String> _dayNames = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun'
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _createQuest(GameService gameService, StorageService storageService) {
    if (_titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a quest title')),
      );
      return;
    }

    final newQuest = Quest(
      id: const Uuid().v4(),
      title: _titleController.text,
      description: _descController.text,
      zone: _selectedZone,
      primaryStat: _selectedZone,
      baseXP: _baseXP,
      baseGold: _baseGold,
      rarity: QuestRarity.values.firstWhere(
        (e) => e.toString().split('.').last == _selectedRarity,
      ),
      type: QuestType.daily,
      statRewards: {_selectedZone: 5},
      difficulty: 1,
      createdDate: DateTime.now(),
      dueDate: DateTime.now().add(const Duration(days: 1)),
      isRepeating: _isRepeated,
      repeatedDays: _selectedDays,
    );

    gameService.createQuest(newQuest);

    // If this is a repeated quest and today is one of the scheduled days, generate it now
    if (_isRepeated && _selectedDays.isNotEmpty) {
      final now = DateTime.now();
      final todayWeekday = now.weekday - 1; // 0=Monday, ..., 6=Sunday

      if (_selectedDays.contains(todayWeekday)) {
        // Generate the daily version immediately
        gameService.generateRepeatedQuestsForToday();
        storageService.saveLastGenerationDate(DateTime.now());
      }
    }

    storageService.saveQuests(gameService.allQuests);

    // Clear form
    _titleController.clear();
    _descController.clear();
    setState(() {
      _selectedZone = 'body';
      _selectedRarity = 'common';
      _baseXP = 50;
      _baseGold = 10;
      _isRepeated = false;
      _selectedDays = [];
    });
  }

  void _completeQuest(
    String questId,
    GameService gameService,
    StorageService storageService,
  ) {
    final result = gameService.completeQuest(questId);

    if (result.success) {
      storageService.saveCharacter(gameService.character);
      storageService.saveQuests(gameService.allQuests);
      storageService.saveAchievements(gameService.achievements);

      _showCompletionDialog(result);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result.message)),
      );
    }
  }

  void _completeExpiredQuest(
    String questId,
    GameService gameService,
    StorageService storageService,
  ) {
    final result = gameService.completeExpiredQuest(questId);

    if (result.success) {
      storageService.saveCharacter(gameService.character);
      storageService.saveQuests(gameService.allQuests);
      storageService.saveAchievements(gameService.achievements);

      _showCompletionDialog(result);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result.message)),
      );
    }
  }

  void _showCompletionDialog(CompletionResult result) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1F2937),
        title: const Text(
          '✨ Quest Completed!',
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            _buildRewardRow('XP Earned', '+${result.xpGained}', Colors.amber),
            const SizedBox(height: 8),
            _buildRewardRow(
                'Gold Earned', '+${result.goldGained}', Colors.amber),
            if (result.levelUp) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFBBF24).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFFBBF24)),
                ),
                child: Column(
                  children: [
                    const Text(
                      '🎉 LEVEL UP! 🎉',
                      style: TextStyle(
                        color: Color(0xFFFBBF24),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Level ${result.newLevel}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            if (result.statBonuses.isNotEmpty) ...[
              const SizedBox(height: 12),
              const Text(
                'Stat Bonuses:',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
              ...result.statBonuses.entries.map((e) {
                final emoji = GameConfig.STAT_EMOJIS[e.key] ?? '•';
                return Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    '$emoji ${e.key}: +${e.value}',
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                );
              }),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Awesome!',
                style: TextStyle(color: Color(0xFFFBBF24))),
          ),
        ],
      ),
    );
  }

  Widget _buildRewardRow(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70)),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final gameService = Provider.of<GameService>(context);
    final storageService = Provider.of<StorageService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quests'),
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateQuestDialog(context),
        backgroundColor: Colors.amber,
        child: const Icon(Icons.add, color: Colors.black),
      ),
      body: gameService.allQuests.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      '📋 No quests yet',
                      style: TextStyle(color: Colors.white70, fontSize: 18),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Create your first quest!',
                      style: TextStyle(color: Colors.white54, fontSize: 14),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: () => _showCreateQuestDialog(context),
                      icon: const Icon(Icons.add),
                      label: const Text('Create Quest'),
                    ),
                  ],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  'Active Quests (${gameService.allQuests.length})',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                ...gameService.allQuests.map((quest) {
                  return _buildQuestCard(
                    quest,
                    () => _completeQuest(quest.id, gameService, storageService),
                    gameService,
                    storageService,
                  );
                }).toList(),
              ],
            ),
    );
  }

  void _showCreateQuestDialog(BuildContext context) {
    final gameService = Provider.of<GameService>(context, listen: false);
    final storageService = Provider.of<StorageService>(context, listen: false);

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) {
          return AlertDialog(
            backgroundColor: const Color(0xFF1F2937),
            title: const Text(
              'Create New Quest',
              style: TextStyle(color: Colors.white),
            ),
            insetPadding: const EdgeInsets.all(16),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  TextField(
                    controller: _titleController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Quest title (e.g., "Go for a run")',
                      hintStyle: const TextStyle(color: Colors.white54),
                      prefixIcon: const Icon(Icons.edit, color: Colors.amber),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Description
                  TextField(
                    controller: _descController,
                    style: const TextStyle(color: Colors.white),
                    maxLines: 2,
                    decoration: InputDecoration(
                      hintText: 'Description (optional)',
                      hintStyle: const TextStyle(color: Colors.white54),
                      prefixIcon:
                          const Icon(Icons.description, color: Colors.amber),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Zone/Stat Selection
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _selectedZone,
                          dropdownColor: const Color(0xFF111827),
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: 'Stat Zone',
                            labelStyle: const TextStyle(color: Colors.amber),
                            prefixIcon: const Icon(Icons.fitness_center,
                                color: Colors.amber),
                          ),
                          items: GameConfig.STAT_NAMES
                              .map((zone) => DropdownMenuItem(
                                    value: zone,
                                    child: Text(zone),
                                  ))
                              .toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setDialogState(() => _selectedZone = value);
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _selectedRarity,
                          dropdownColor: const Color(0xFF111827),
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: 'Rarity',
                            labelStyle: const TextStyle(color: Colors.amber),
                            prefixIcon:
                                const Icon(Icons.star, color: Colors.amber),
                          ),
                          items: [
                            'common',
                            'uncommon',
                            'rare',
                            'epic',
                            'legendary'
                          ]
                              .map((rarity) => DropdownMenuItem(
                                    value: rarity,
                                    child: Text(rarity),
                                  ))
                              .toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setDialogState(() => _selectedRarity = value);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // XP and Gold
                  Row(
                    children: [
                      Expanded(
                        child: _buildNumberInput(
                          label: 'Base XP',
                          value: _baseXP,
                          onChanged: (v) => setDialogState(() => _baseXP = v),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildNumberInput(
                          label: 'Base Gold',
                          value: _baseGold,
                          onChanged: (v) => setDialogState(() => _baseGold = v),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Repeated Quest Checkbox
                  CheckboxListTile(
                    value: _isRepeated,
                    onChanged: (value) {
                      setDialogState(() {
                        _isRepeated = value ?? false;
                        if (!_isRepeated) {
                          _selectedDays = [];
                        }
                      });
                    },
                    title: const Text(
                      'Repeat Every Week',
                      style: TextStyle(color: Colors.white),
                    ),
                    subtitle: const Text('Auto-create on selected days'),
                    contentPadding: EdgeInsets.zero,
                    activeColor: Colors.amber,
                  ),
                  // Day Selection (show only if repeated)
                  if (_isRepeated) ...[
                    const SizedBox(height: 12),
                    const Text(
                      'Select Days:',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: List.generate(
                        7,
                        (index) => FilterChip(
                          label: Text(_dayNames[index]),
                          selected: _selectedDays.contains(index),
                          onSelected: (selected) {
                            setDialogState(() {
                              if (selected) {
                                _selectedDays.add(index);
                                _selectedDays.sort();
                              } else {
                                _selectedDays.remove(index);
                              }
                            });
                          },
                          backgroundColor: Colors.grey[800],
                          selectedColor: Colors.amber.withOpacity(0.7),
                          labelStyle: TextStyle(
                            color: _selectedDays.contains(index)
                                ? Colors.black
                                : Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancel',
                    style: TextStyle(color: Colors.white70)),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  if (_titleController.text.isEmpty) {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(
                      const SnackBar(
                          content: Text('Please enter a quest title')),
                    );
                    return;
                  }

                  _createQuest(gameService, storageService);
                  Navigator.pop(dialogContext);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content:
                            Text('Quest "${_titleController.text}" created!')),
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text('Create'),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildNumberInput({
    required String label,
    required int value,
    required Function(int) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.remove, size: 18),
              onPressed: () => onChanged(max(10, value - 10)),
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            ),
            Expanded(
              child: Text(
                value.toString(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.amber,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.add, size: 18),
              onPressed: () => onChanged(value + 10),
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuestCard(
    Quest quest,
    VoidCallback onComplete,
    GameService gameService,
    StorageService storageService,
  ) {
    final emoji = GameConfig.STAT_EMOJIS[quest.primaryStat] ?? '•';
    final color = GameConfig.STAT_COLORS[quest.primaryStat] ?? Colors.white;

    return Card(
      color: const Color(0xFF1F2937),
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            emoji,
                            style: const TextStyle(fontSize: 20),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              quest.title,
                              style: Theme.of(context).textTheme.titleMedium,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Container(
                        constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width * 0.3),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.amber.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: Colors.amber, width: 1),
                        ),
                        child: Text(
                          _getDateLabel(quest.dueDate),
                          style: const TextStyle(
                            color: Colors.amber,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (quest.description.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          quest.description,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Stats
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatBadge('XP', '${quest.getXPReward()}', Colors.amber),
                _buildStatBadge('Gold', '${quest.baseGold}', Colors.amber),
                _buildStatBadge(
                  'Rarity',
                  quest.rarity.toString().split('.').last,
                  color,
                ),
                _buildStatusBadge(quest.status),
              ],
            ),
            const SizedBox(height: 12),
            // Action Buttons (View/Edit/Delete)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _showQuestDetails(
                        context, quest, gameService, storageService),
                    icon: const Icon(Icons.info_outline, size: 18),
                    label: const Text('Details'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _showEditQuestDialog(
                        context, quest, gameService, storageService),
                    icon: const Icon(Icons.edit, size: 18),
                    label: const Text('Edit'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _showDeleteConfirmation(
                        context, quest, gameService, storageService),
                    icon: const Icon(Icons.delete, size: 18),
                    label: const Text('Delete'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Complete/Failed Button
            if (quest.status != QuestStatus.completed)
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (quest.isExpired) ...[
                    // Expired quest - show options
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.orange),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.schedule, color: Colors.orange, size: 18),
                          SizedBox(width: 8),
                          Text(
                            'Quest Expired',
                            style:
                                TextStyle(color: Colors.orange, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => _completeExpiredQuest(
                              quest.id,
                              gameService,
                              storageService,
                            ),
                            icon: const Icon(Icons.check, size: 18),
                            label: const Text('Complete'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              gameService.keepExpiredQuestFailed(quest.id);
                              storageService.saveQuests(gameService.allQuests);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Quest "${quest.title}" marked as failed',
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.close, size: 18),
                            label: const Text('Keep Failed'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ] else ...[
                    // Normal quest
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: onComplete,
                        child: const Text('Complete Quest'),
                      ),
                    ),
                  ],
                ],
              )
            else
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_circle, color: Colors.green, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Completed',
                      style: TextStyle(color: Colors.green),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _getDateLabel(DateTime? dueDate) {
    if (dueDate == null) return 'No Date';

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final questDate = DateTime(dueDate.year, dueDate.month, dueDate.day);

    if (questDate == today) {
      return 'Today';
    } else if (questDate == tomorrow) {
      return 'Tomorrow';
    } else {
      return '${dueDate.day.toString().padLeft(2, '0')}/${dueDate.month.toString().padLeft(2, '0')}/${dueDate.year}';
    }
  }

  void _showQuestDetails(BuildContext context, Quest quest,
      GameService gameService, StorageService storageService) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1F2937),
        title: const Text(
          'Quest Details',
          style: TextStyle(color: Colors.white),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDetailRow('Title', quest.title),
              const SizedBox(height: 12),
              _buildDetailRow(
                  'Description',
                  quest.description.isEmpty
                      ? '(No description)'
                      : quest.description),
              const SizedBox(height: 12),
              _buildDetailRow('Stat', quest.primaryStat),
              const SizedBox(height: 12),
              _buildDetailRow(
                  'Rarity', quest.rarity.toString().split('.').last),
              const SizedBox(height: 12),
              _buildDetailRow('XP Reward', '${quest.getXPReward()}'),
              const SizedBox(height: 12),
              _buildDetailRow('Gold Reward', '${quest.baseGold}'),
              const SizedBox(height: 12),
              _buildDetailRow('Due Date', _getDateLabel(quest.dueDate)),
              const SizedBox(height: 12),
              _buildDetailRow('Status',
                  quest.status.toString().split('.').last.toUpperCase()),
              if (quest.isRepeating) ...[
                const SizedBox(height: 12),
                _buildDetailRow(
                    'Repeating On',
                    quest.repeatedDays.map((day) {
                      final days = [
                        'Mon',
                        'Tue',
                        'Wed',
                        'Thu',
                        'Fri',
                        'Sat',
                        'Sun'
                      ];
                      return days[day];
                    }).join(', ')),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close', style: TextStyle(color: Colors.amber)),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: const TextStyle(
                color: Colors.white70, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            style: const TextStyle(color: Colors.white),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        ),
      ],
    );
  }

  void _showEditQuestDialog(BuildContext context, Quest quest,
      GameService gameService, StorageService storageService) {
    final titleController = TextEditingController(text: quest.title);
    final descController = TextEditingController(text: quest.description);
    String selectedZone = quest.primaryStat;
    String selectedRarity = quest.rarity.toString().split('.').last;
    int baseXP = quest.baseXP;
    int baseGold = quest.baseGold;
    List<int> selectedDays = List.from(quest.repeatedDays);

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFF1F2937),
          title:
              const Text('Edit Quest', style: TextStyle(color: Colors.white)),
          insetPadding: const EdgeInsets.all(16),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: titleController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Quest title',
                    hintStyle: const TextStyle(color: Colors.white54),
                    prefixIcon: const Icon(Icons.edit, color: Colors.amber),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descController,
                  style: const TextStyle(color: Colors.white),
                  maxLines: 2,
                  decoration: InputDecoration(
                    hintText: 'Description',
                    hintStyle: const TextStyle(color: Colors.white54),
                    prefixIcon:
                        const Icon(Icons.description, color: Colors.amber),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: selectedZone,
                        dropdownColor: const Color(0xFF111827),
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          labelText: 'Stat',
                          labelStyle: const TextStyle(color: Colors.amber),
                        ),
                        items: GameConfig.STAT_NAMES
                            .map((zone) => DropdownMenuItem(
                                value: zone, child: Text(zone)))
                            .toList(),
                        onChanged: (value) {
                          if (value != null)
                            setDialogState(() => selectedZone = value);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: selectedRarity,
                        dropdownColor: const Color(0xFF111827),
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          labelText: 'Rarity',
                          labelStyle: const TextStyle(color: Colors.amber),
                        ),
                        items: [
                          'common',
                          'uncommon',
                          'rare',
                          'epic',
                          'legendary'
                        ]
                            .map((r) =>
                                DropdownMenuItem(value: r, child: Text(r)))
                            .toList(),
                        onChanged: (value) {
                          if (value != null)
                            setDialogState(() => selectedRarity = value);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildNumberInput(
                        label: 'XP',
                        value: baseXP,
                        onChanged: (v) => setDialogState(() => baseXP = v),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildNumberInput(
                        label: 'Gold',
                        value: baseGold,
                        onChanged: (v) => setDialogState(() => baseGold = v),
                      ),
                    ),
                  ],
                ),
                if (quest.isRepeating) ...[
                  const SizedBox(height: 16),
                  const Text('Repeat On:',
                      style: TextStyle(color: Colors.white70, fontSize: 12)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: List.generate(
                      7,
                      (index) => FilterChip(
                        label: Text(_dayNames[index]),
                        selected: selectedDays.contains(index),
                        onSelected: (selected) {
                          setDialogState(() {
                            if (selected) {
                              selectedDays.add(index);
                              selectedDays.sort();
                            } else {
                              selectedDays.remove(index);
                            }
                          });
                        },
                        backgroundColor: Colors.grey[800],
                        selectedColor: Colors.amber.withOpacity(0.7),
                        labelStyle: TextStyle(
                          color: selectedDays.contains(index)
                              ? Colors.black
                              : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child:
                  const Text('Cancel', style: TextStyle(color: Colors.white70)),
            ),
            ElevatedButton.icon(
              onPressed: () {
                gameService.updateQuest(
                  quest.id,
                  title: titleController.text,
                  description: descController.text,
                  primaryStat: selectedZone,
                  rarity: selectedRarity,
                  baseXP: baseXP,
                  baseGold: baseGold,
                  dueDate: quest.dueDate,
                  repeatedDays: quest.isRepeating ? selectedDays : null,
                );
                storageService.saveQuests(gameService.allQuests);
                Navigator.pop(dialogContext);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content:
                          Text('Quest "${titleController.text}" updated!')),
                );
              },
              icon: const Icon(Icons.save),
              label: const Text('Update'),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, Quest quest,
      GameService gameService, StorageService storageService) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1F2937),
        title:
            const Text('Delete Quest?', style: TextStyle(color: Colors.white)),
        content: Text(
          'Are you sure you want to delete "${quest.title}"? This action cannot be undone.',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
          ElevatedButton(
            onPressed: () {
              gameService.deleteQuest(quest.id);
              storageService.saveQuests(gameService.allQuests);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Quest "${quest.title}" deleted')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Widget _buildStatBadge(String label, String value, dynamic color) {
    final displayColor = color is Color ? color : Colors.white;
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 10),
        ),
        Text(
          value,
          style: TextStyle(
            color: displayColor,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildStatusBadge(QuestStatus status) {
    final statusText = status.toString().split('.').last.toUpperCase();
    final color =
        status == QuestStatus.completed ? Colors.green : Colors.orange;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color),
      ),
      child: Text(
        statusText,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

int max(int a, int b) => a > b ? a : b;
