# LIFE RPG - Flutter Game of Life
## A Single-Player Life Management RPG

Transform your real-world goals into an epic RPG adventure!

---

## 🎮 Project Overview

**LIFE** is an innovative life management application built with Flutter that treats the user as the Main Character (MC) in their own story. Every real-world action becomes a heroic quest, personal growth becomes stat progression, and consistency becomes the path to legendary status.

### Key Features
- ⚔️ **Character Progression**: 5-stat RPG system (Body, Mind, Wealth, Social, Discipline)
- 🎯 **Quest System**: Daily, Weekly, and Boss missions with XP rewards
- 🏆 **Achievement System**: 20+ unlockable achievements and milestones
- 📊 **Stat Tracking**: Visual stat bars and progression indicators
- 🎨 **Game-Like UI**: RPG menus, progress bars, and satisfying animations
- 🔥 **Streak Bonuses**: Maintain consistency for XP multipliers
- 💰 **Loot & Rewards**: Gold currency and Soul Points for cosmetics
- 🌍 **Life Zones**: 5 different life domains to master
- 📈 **Leveling System**: Level from 1 to 100+ with exponential XP scaling

---

## 🏗️ Project Structure

```
lib/
├── models/
│   ├── character.dart      # Main character stats and progression
│   ├── quest.dart          # Quest and mission definitions
│   ├── achievement.dart    # Achievement system
│   └── index.dart          # Model exports
├── screens/                # UI Screens (to be built)
├── widgets/                # Reusable UI widgets
│   └── game_bars.dart      # XP/Stat progress bars, level display
├── services/
│   └── game_service.dart   # Core game logic and state management
├── config/
│   └── game_config.dart    # Game constants and settings
├── utils/                  # Utility functions
└── main.dart               # App entry point (to be created)

assets/
├── images/                 # Game graphics and sprites
└── sounds/                 # Audio effects and music

GAME_DESIGN_DOCUMENT.md    # Detailed game design and mechanics
```

---

## 🎮 Core Game Mechanics

### Character Stats (5 Core Pillars)
| Stat | Emoji | Domain | Multiplier Effect |
|------|-------|--------|-------------------|
| **BODY** | 🔴 | Health & Fitness | Max HP = 100 + (BODY × 2) |
| **MIND** | 🧠 | Learning & Mental | Focus = 50 + (MIND × 1.5) |
| **WEALTH** | 💰 | Career & Finance | Gold × [1.0 + (WEALTH × 0.1)] |
| **SOCIAL** | 👥 | Relationships | Unlock features at SOCIAL ≥ 50 |
| **DISCIPLINE** | ⚡ | Willpower & Streaks | XP × [1.0 + (DISCIPLINE × 0.05)] |

### Leveling System
- **Formula**: `XP_Required(Level N) = 100 × N × (1.1 ^ N)`
- **Level 1→2**: 110 XP
- **Level 10→11**: 2,594 XP
- **Level 30→31**: 342,894 XP
- **Level 100**: ~1 year of consistent play

### Quest System

**Quest Types**
- 📅 **Daily Quests**: 30 min - 2 hours, 50-150 XP
- 📆 **Weekly Quests**: 2-8 hours, 200-500 XP
- ⚔️ **Boss Missions**: 30+ days, 1000-5000 XP
- 🔄 **Habit Quests**: Repeating daily routines, 10-20 XP

**Rarity Tiers** (XP Multipliers)
- Common ⚪: 1x XP
- Uncommon 🟢: 1.5x XP
- Rare 🔵: 2x XP
- Epic 🟣: 2.5x XP
- Legendary 🟡: 3x XP

### Streak Bonuses
- **3-Day Streak**: 1.5x XP
- **7-Day Streak**: 2x XP
- **14-Day Streak**: 2.25x XP
- **30-Day Streak**: 3x XP

---

## 📦 Dependencies

This project uses:

```yaml
# State Management
provider: ^6.0.0

# Local Storage
hive: ^2.2.0
hive_flutter: ^1.1.0

# Animations
animations: ^2.0.0

# Audio Effects
just_audio: ^0.9.0

# Utilities
intl: ^0.19.0
uuid: ^4.0.0
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0.0+)
- Dart SDK
- iOS/Android development environment (optional)

### Installation

1. **Clone the repository**
   ```bash
   cd game_of_life
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Build runner (for code generation)**
   ```bash
   flutter pub run build_runner build
   ```

4. **Run the app**
   ```bash
   # iOS
   flutter run -d <device_id>
   
   # Android
   flutter run -d <device_id>
   
   # Web
   flutter run -d chrome
   ```

---

## 🎨 Design Direction

### Visual Style
- **Theme**: Dark/Purple game aesthetic
- **Accents**: Gold (rewards), Neon Green (progress)
- **Feedback**: Animations for every interaction
- **Typography**: Bold headers, readable body text

### Color Palette
- 🔴 Body: #EF4444 (Red)
- 🧠 Mind: #3B82F6 (Blue)
- 💰 Wealth: #FBBF24 (Gold)
- 👥 Social: #06B6D4 (Cyan)
- ⚡ Discipline: #A855F7 (Purple)

### Animations
- **XP Gain**: Floating "+50 XP" with scale animation
- **Level Up**: Screen shake, confetti, triumphant sound
- **Progress**: Smooth bar fill animations
- **Stat Boost**: Glow effect on stat numbers

---

## 📋 Development Roadmap

### Phase 1: MVP (Core Mechanics)
- [x] Character model and stat system
- [x] Quest and achievement models
- [x] Game service with core logic
- [x] XP and leveling calculations
- [ ] Persistent data storage (Hive)
- [ ] Home screen UI
- [ ] Quest log and tracking UI
- [ ] Profile and stats screen

### Phase 2: Extended Features
- [ ] Zone selection system
- [ ] Leaderboards (local)
- [ ] Cosmetics shop
- [ ] Perk system
- [ ] Advanced streak mechanics

### Phase 3: Social & Polish
- [ ] Cloud sync
- [ ] Multiplayer features
- [ ] Sound effects and music
- [ ] Analytics and insights
- [ ] Settings and customization

---

## 📖 Game Design Philosophy

### Core Principles
1. **No Punishment** - Missing quests = "objectives failed," never shame
2. **Consistency Rewarded** - Streaks are the true path to power
3. **Flexible Difficulty** - Players create their own quests
4. **Visible Progress** - Every action moves a bar
5. **Attainable Goals** - Level 100 should take ~1 year
6. **Social Encouragement** - Leaderboards inspire, don't shame

### Tone
- Supportive game master, not a harsh task manager
- Celebrate progress, however small
- Treat challenges as adventures, not chores
- Make the player feel like the hero of their story

---

## 🎯 Life Zones

Each zone represents a major life domain:

| Zone | Emoji | Theme | Boss | Stat |
|------|-------|-------|------|------|
| Body Realm | 🏋️ | Fantasy athletic | The Sloth Dragon | BODY |
| Mind Citadel | 🧠 | Mystical library | The Fog of Confusion | MIND |
| Wealth Guild | 💰 | Merchant marketplace | The Dragon of Debt | WEALTH |
| Social Nexus | 👥 | Tavern gathering | The Isolation Tower | SOCIAL |
| Discipline Nexus | ⚡ | Zen temple | The Void of Inconsistency | DISCIPLINE |

---

## 🛠️ Architecture

### State Management
Using **Provider** pattern for reactive updates:
- `GameService` manages core game state
- `StreamControllers` emit changes to UI
- Character, quests, and achievements update in real-time

### Data Persistence
- **Hive**: Local database for character and quest data
- **JSON Serialization**: Easy backup and cloud sync
- **Automatic Saving**: Changes persist immediately

### Services
- `GameService`: Quest completion, XP calculations, achievements
- `StorageService` (to build): Hive persistence
- `AudioService` (to build): Sound effects and feedback

---

## 📱 UI Components (Implemented)

### Widgets
- **XPBar**: Animated experience progress with counters
- **StatBar**: Individual stat progress with animations
- **LevelDisplay**: Character level with gradient styling
- **StreakDisplay**: Streak counter with animated fire emoji
- **QuestCard**: Quest display with rarity colors (to build)
- **RewardPopup**: XP/loot feedback animations (to build)

---

## 🎓 Next Steps for Development

1. **Create Main App Entry Point**
   - Initialize GameService
   - Set up Provider for state management
   - Create navigation structure

2. **Build Home Screen**
   - Character portrait and level
   - Daily quest preview
   - Stat overview with bars

3. **Implement Quest Log Screen**
   - Active quests list
   - Available quests by zone
   - Quest detail view

4. **Create Profile Screen**
   - Full stat breakdown
   - Achievements display
   - Lifetime statistics

5. **Add Data Persistence**
   - Integrate Hive for storage
   - Implement save/load functions
   - Auto-backup system

6. **Polish & Animations**
   - Add sound effects
   - Implement visual feedback
   - Refine animations

---

## 📚 References

- **Game Design Concepts**: GAME_DESIGN_DOCUMENT.md
- **Flutter Documentation**: https://flutter.dev/docs
- **Provider Pattern**: https://pub.dev/packages/provider
- **Hive Database**: https://docs.hivedb.dev

---

## 🤝 Contributing

This is a personal project, but feel free to fork and adapt it!

---

## 📄 License

This project is open source and available for personal use.

---

## 💭 Philosophy

> "Life is the ultimate RPG. Every choice matters. Every day is a new quest. Every small victory is a step toward legend status."

The goal of LIFE RPG is to make personal growth feel like an exciting adventure—because it truly is.

**Now go forth, adventurer. Your legend awaits! 🗡️✨**
