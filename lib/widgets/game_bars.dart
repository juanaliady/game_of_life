import 'package:flutter/material.dart';
import '../config/game_config.dart';

/// Animated XP/Progress Bar widget
class XPBar extends StatefulWidget {
  final double progress; // 0.0 to 1.0
  final int currentXP;
  final int maxXP;
  final bool animated;

  const XPBar({
    Key? key,
    required this.progress,
    required this.currentXP,
    required this.maxXP,
    this.animated = true,
  }) : super(key: key);

  @override
  State<XPBar> createState() => _XPBarState();
}

class _XPBarState extends State<XPBar> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _progressAnimation = Tween<double>(begin: 0, end: widget.progress).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    if (widget.animated) {
      _animationController.forward();
    }
  }

  @override
  void didUpdateWidget(XPBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.progress != widget.progress) {
      _progressAnimation =
          Tween<double>(begin: oldWidget.progress, end: widget.progress)
              .animate(CurvedAnimation(
                  parent: _animationController, curve: Curves.easeInOut));
      _animationController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Experience',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: AnimatedBuilder(
            animation: _progressAnimation,
            builder: (context, child) {
              return LinearProgressIndicator(
                value: _progressAnimation.value,
                minHeight: 16,
                backgroundColor: Colors.grey.withOpacity(0.3),
                valueColor: AlwaysStoppedAnimation<Color>(
                  Colors.amber.shade400,
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '${widget.currentXP} / ${widget.maxXP} XP',
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ],
    );
  }
}

/// Stat Bar Widget - Shows individual stat progress
class StatBar extends StatefulWidget {
  final String statName;
  final int currentValue;
  final int maxValue;
  final bool showDetails;

  const StatBar({
    Key? key,
    required this.statName,
    required this.currentValue,
    this.maxValue = 100,
    this.showDetails = false,
  }) : super(key: key);

  @override
  State<StatBar> createState() => _StatBarState();
}

class _StatBarState extends State<StatBar> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<int> _valueAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _valueAnimation = IntTween(begin: 0, end: widget.currentValue).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _animationController.forward();
  }

  @override
  void didUpdateWidget(StatBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentValue != widget.currentValue) {
      _valueAnimation =
          IntTween(begin: oldWidget.currentValue, end: widget.currentValue)
              .animate(CurvedAnimation(
                  parent: _animationController, curve: Curves.easeInOut));
      _animationController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final emoji = GameConfig.STAT_EMOJIS[widget.statName] ?? '⚪';
    final colorHex = GameConfig.STAT_COLORS[widget.statName] ?? '#808080';
    final color = Color(int.parse(colorHex.replaceFirst('#', '0xff')));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$emoji ${widget.statName.toUpperCase()}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            if (widget.showDetails)
              AnimatedBuilder(
                animation: _valueAnimation,
                builder: (context, child) {
                  return Text(
                    '${_valueAnimation.value}/${widget.maxValue}',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: color,
                          fontWeight: FontWeight.bold,
                        ),
                  );
                },
              ),
          ],
        ),
        const SizedBox(height: 4),
        AnimatedBuilder(
          animation: _valueAnimation,
          builder: (context, child) {
            double progress = _valueAnimation.value / widget.maxValue;
            return ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress.clamp(0, 1),
                minHeight: 12,
                backgroundColor: Colors.grey.withOpacity(0.2),
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            );
          },
        ),
      ],
    );
  }
}

/// Level Display Widget
class LevelDisplay extends StatefulWidget {
  final int level;
  final double xpProgress;
  final bool showAnimation;

  const LevelDisplay({
    Key? key,
    required this.level,
    required this.xpProgress,
    this.showAnimation = false,
  }) : super(key: key);

  @override
  State<LevelDisplay> createState() => _LevelDisplayState();
}

class _LevelDisplayState extends State<LevelDisplay>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    if (widget.showAnimation) {
      _scaleController.forward();
    }
  }

  @override
  void didUpdateWidget(LevelDisplay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.level != widget.level && widget.showAnimation) {
      _scaleController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween<double>(begin: 0.8, end: 1.0).animate(
        CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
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
          children: [
            Text(
              'LEVEL',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              '${widget.level}',
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: widget.xpProgress,
                minHeight: 6,
                backgroundColor: Colors.white.withOpacity(0.3),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Streak Display Widget
class StreakDisplay extends StatefulWidget {
  final int currentStreak;
  final int longestStreak;

  const StreakDisplay({
    Key? key,
    required this.currentStreak,
    required this.longestStreak,
  }) : super(key: key);

  @override
  State<StreakDisplay> createState() => _StreakDisplayState();
}

class _StreakDisplayState extends State<StreakDisplay>
    with SingleTickerProviderStateMixin {
  late AnimationController _fireController;

  @override
  void initState() {
    super.initState();
    _fireController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _fireController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        border: Border.all(color: Colors.orange, width: 2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          ScaleTransition(
            scale: Tween<double>(begin: 0.9, end: 1.1).animate(_fireController),
            child: const Text(
              '🔥',
              style: TextStyle(fontSize: 24),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'STREAK: ${widget.currentStreak} days',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          Text(
            'Best: ${widget.longestStreak} days',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontSize: 10,
                ),
          ),
        ],
      ),
    );
  }
}
