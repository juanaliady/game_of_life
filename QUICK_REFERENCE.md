# LIFE RPG - Quick Reference Card

## 🎮 One-Page Game Overview

### Core Concept
Transform real-world goals into an epic RPG. **You** are the Main Character (MC). Every action is a quest. Every day is an opportunity to level up.

### 5 Core Stats
```
🔴 BODY       → Fitness & Health (HP multiplier)
🧠 MIND       → Learning & Focus (Focus multiplier)
💰 WEALTH     → Career & Finance (Gold multiplier)
👥 SOCIAL     → Relationships & Network (Feature unlock)
⚡ DISCIPLINE → Willpower & Consistency (XP multiplier)
```

### Quest Types & XP
```
Daily    → 50-150 XP    (30 min - 2 hours)
Weekly   → 200-500 XP   (2-8 hours)
Boss     → 1000-5000 XP (30+ days)
Habit    → 10-20 XP     (Repeating daily)
```

### Rarities & Multipliers
```
⚪ Common       → 1.0x XP
🟢 Uncommon    → 1.5x XP
🔵 Rare        → 2.0x XP
🟣 Epic        → 2.5x XP
🟡 Legendary   → 3.0x XP
```

### XP Formula
```
Level 1→2:  110 XP
Level 10→11: 2,594 XP
Level 30→31: 342,894 XP
Level 100:  ~1 year consistent play

Formula: XP_Required(N) = 100 × N × (1.1 ^ N)
```

### Streak Multipliers
```
3-day    → 1.5x XP
7-day    → 2.0x XP
14-day   → 2.25x XP
30-day   → 3.0x XP
```

### Currency System
```
💰 GOLD        → Earned from quests (affected by Wealth stat)
✨ SOUL POINTS → 1 per 100 stat points (for premium cosmetics)
```

---

## 📁 Quick File Locations

### To Understand the Game
```
📖 GAME_DESIGN_DOCUMENT.md    ← Complete mechanics
🎨 UI_UX_SPECIFICATION.md     ← All screen designs
📋 PROJECT_SUMMARY.md          ← Quick overview
```

### To Start Coding
```
📁 lib/models/                ← Character, Quest, Achievement
📁 lib/services/              ← GameService (core logic)
📁 lib/widgets/               ← UI components
📄 lib/main.dart              ← App entry point
```

### To Build Features
```
📖 IMPLEMENTATION_GUIDE.md    ← Step-by-step instructions
📋 README.md                  ← Features & dependencies
🎯 FILE_INVENTORY.md          ← What exists
```

---

## ⚙️ Game Mechanics Quick Reference

### Character Progression
```
Level Up
  ↓
Unlock Features
  ↓
Access New Zones
  ↓
More Stat Growth
  ↓
Become Legend
```

### Quest Completion Loop
```
1. Browse Quests
2. Accept Quest
3. Work on Real-World Task
4. Track Progress
5. Complete Quest
6. Get Rewards (XP, Gold, Stats)
7. Check Achievements
8. Repeat
```

### Reward System
```
Quest Completion
  ├→ XP (× Discipline Multiplier)
  ├→ Gold (× Wealth Multiplier)
  ├→ Stat Points (domain-specific)
  ├→ Streak Bonus (× Streak Multiplier)
  └→ Loot Drop (cosmetics/perks)
```

---

## 🎨 Color Palette (Hex Codes)

### Primary
```
#FBBF24  ← Gold (rewards, highlights)
#1F2937  ← Purple Dark (primary BG)
#111827  ← Purple Darker (secondary BG)
```

### Stat Colors
```
#EF4444  ← Red (Body)
#3B82F6  ← Blue (Mind)
#FBBF24  ← Gold (Wealth)
#06B6D4  ← Cyan (Social)
#A855F7  ← Purple (Discipline)
```

### Semantic
```
#22C55E  ← Green (Success)
#F97316  ← Orange (Warning)
#DC2626  ← Red (Error)
```

---

## 🏆 Key Level Milestones

```
Level 1   → Game Start
Level 5   → Streak Tracker
Level 10  → Advanced Stats
Level 15  → Zone Selection
Level 20  → Boss Missions
Level 25  → Character Customization
Level 30  → Achievements
Level 50  → Perks System
Level 100 → Legend Status
```

---

## 🌍 5 Life Zones

### 🏋️ The Body Realm
- Health, fitness, nutrition, sleep
- Boss: "The Sloth Dragon"
- Stat: BODY

### 🧠 The Mind Citadel
- Learning, creativity, focus, meditation
- Boss: "The Fog of Confusion"
- Stat: MIND

### 💰 The Wealth Guild
- Career, projects, savings, investments
- Boss: "The Dragon of Debt"
- Stat: WEALTH

### 👥 The Social Nexus
- Relationships, networking, community
- Boss: "The Isolation Tower"
- Stat: SOCIAL

### ⚡ The Discipline Nexus
- Streaks, consistency, multi-domain challenges
- Boss: "The Void of Inconsistency"
- Stat: DISCIPLINE

---

## 📊 UI Screens (6 Total)

```
1. HOME SCREEN
   - Character card
   - Quick stats overview
   - Daily quest preview
   
2. QUEST LOG
   - All quests by type
   - Active quests
   - Progress tracking
   
3. PROFILE
   - Full stat breakdown
   - Achievements
   - Lifetime stats
   
4. ZONE MAP
   - 5 zone cards
   - Zone levels
   - Boss mission status
   
5. QUEST COMPLETION
   - Reward animation
   - XP gained
   - Loot drops
   
6. LEADERBOARD
   - Ranking by stat
   - Streak comparison
   - Monthly/weekly filter
```

---

## 🎯 Top Game Design Principles

1. **No Punishment** - Frame failures as "missed objectives"
2. **Consistency Rewarded** - Streaks are primary progression path
3. **Visible Progress** - Every action moves a bar somewhere
4. **Flexible Difficulty** - Players create their own quests
5. **Attainable Goals** - Level 100 = ~1 year of play
6. **Supportive Tone** - Game master energy, not task manager

---

## ⚡ Multiplier Quick Math

### Discipline XP Multiplier
```
Multiplier = 1.0 + (DISCIPLINE × 0.05) / 100

At DISCIPLINE 50:   1.025x
At DISCIPLINE 100:  1.05x
At DISCIPLINE 200:  1.10x
```

### Wealth Gold Multiplier
```
Multiplier = 1.0 + (WEALTH × 0.1) / 100

At WEALTH 50:   1.05x
At WEALTH 100:  1.10x
At WEALTH 200:  1.20x
```

### Combined Multiplier Example
```
Base XP: 100
Quest Rarity: Rare (2.0x)
Streak: 7-day (2.0x)
Discipline: 100 pts (1.05x)
Total: 100 × 2.0 × 2.0 × 1.05 = 420 XP ⭐
```

---

## 📱 Dependencies List

```
provider               → State management
hive / hive_flutter    → Local database
animations             → Flutter animations
just_audio             → Sound effects
intl                   → Date formatting
uuid                   → ID generation
http                   → Networking
json_serializable      → JSON conversion
```

---

## 🚀 Development Phases

| Phase | Duration | Focus |
|-------|----------|-------|
| 1 | Week 1-2 | Core screens & data persistence |
| 2 | Week 3-4 | Extended features (zones, perks) |
| 3 | Week 5-6 | Polish & animations |
| 4 | Week 7+ | Beta testing & refinement |

---

## ✅ File Checklist

### Created (13 Files)
- [x] Character model
- [x] Quest model
- [x] Achievement model
- [x] GameService
- [x] Game configuration
- [x] Game widgets (bars, display)
- [x] Main app with home screen
- [x] Design document
- [x] UI/UX specification
- [x] README
- [x] Implementation guide
- [x] Project summary
- [x] pubspec.yaml

### To Create
- [ ] StorageService (persistence)
- [ ] AudioService (sound effects)
- [ ] HomeScreen (extract from main)
- [ ] QuestLogScreen
- [ ] ProfileScreen
- [ ] ZoneMapScreen
- [ ] AchievementScreen
- [ ] QuestCardWidget
- [ ] RewardPopupWidget
- [ ] Additional widgets

---

## 🎮 Test Data Generation

### Sample Quest
```dart
Quest(
  id: 'q_001',
  title: 'Complete 30-min Workout',
  zone: 'body',
  type: QuestType.daily,
  rarity: QuestRarity.uncommon,
  baseXP: 150,
  baseGold: 25,
  statRewards: {'body': 15, 'discipline': 5},
)
```

### Sample Achievement
```dart
Achievement(
  id: 'ach_7day_streak',
  title: 'Unstoppable',
  description: 'Maintain a 7-day streak',
  icon: '⚡',
  requirement: 'Maintain a 7-day streak',
)
```

---

## 🔗 Important Methods

### In Character Model
```dart
character.addXP(amount)           // Increase XP
character.addGold(amount)         // Increase gold
character.addStatPoints(stat, pts) // Increase stat
character.updateStreak(date)      // Update streak
character.getStreakMultiplier()   // Get 1.0-3.0x
character.getDisciplineMultiplier() // Get XP bonus
```

### In GameService
```dart
gameService.completeQuest(questId)  // Complete & reward
gameService.createQuest(quest)      // Add new quest
gameService.getActiveQuests()       // Get active
gameService.getQuestsByZone(zone)   // Filter by zone
gameService._checkAchievements()    // Check unlocks
```

---

## 💡 Pro Tips

1. **Streak is King** - 30-day streak = 3x XP multiplier
2. **Balance Stats** - No single stat unlocks everything
3. **Boss Missions** - Long-term goals with milestone rewards
4. **Cosmetics** - Soul Points reward consistency, not spending
5. **Leaderboards** - Social comparison, not punishment
6. **Audio Feedback** - Sound makes every action satisfying

---

## 🎯 Next 5 Steps

1. `flutter run` → See it in action
2. Extract home screen → Separate file
3. Build quest log → Full quest management
4. Add persistence → Hive storage
5. Create profile screen → Character stats view

---

## 📞 Support Resources

### In This Project
- Questions about mechanics? → GAME_DESIGN_DOCUMENT.md
- Questions about UI? → UI_UX_SPECIFICATION.md
- Questions about code? → IMPLEMENTATION_GUIDE.md
- Quick lookup? → This file!

### External Resources
- Flutter: https://flutter.dev/docs
- Provider: https://pub.dev/packages/provider
- Material Design: https://material.io/design

---

## ✨ Remember

This isn't just a productivity app. It's a **game**. Everything should:
- ✨ Feel rewarding
- 🎮 Look game-like
- 🎵 Sound satisfying
- 📈 Show progress
- 🏆 Celebrate wins

**Now go build something amazing!** 🚀

---

**Last Updated**: January 28, 2026  
**Project Status**: Foundation Complete  
**Next Milestone**: MVP with 4 core screens
