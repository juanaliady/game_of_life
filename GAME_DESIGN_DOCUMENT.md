# LIFE: The RPG - Game Design Document

## 📖 Overview

**LIFE** is a single-player life management RPG where the player takes on the role of the Main Character (MC) in their own story. Real-world actions become heroic quests, personal growth becomes stat progression, and consistency becomes the path to legendary status.

---

## 🎮 Core Gameplay Loop

```
1. EXPLORE → Browse available Quests in different Life Zones
2. ACCEPT → Commit to a Quest by setting it as active
3. COMPLETE → Track progress and finish the Quest
4. REWARD → Gain XP, Stats, and Loot
5. REFLECT → Level up, unlock rewards, and plan next Quests
6. REPEAT → Build streaks, master zones, achieve mastery
```

---

## 👤 Character Stats System

The MC has **5 Core Stats** representing different life domains:

### 1. **BODY** (Health & Fitness)
- Governs physical quests (exercise, sleep, nutrition, hygiene)
- Affects stamina and energy recovery
- Max HP = 100 + (BODY × 2)

### 2. **MIND** (Mental Health & Learning)
- Governs intellectual quests (study, meditation, creative work, skill-building)
- Affects focus duration and learning speed
- Max Focus = 50 + (MIND × 1.5)

### 3. **WEALTH** (Finance & Career)
- Governs professional quests (work tasks, savings, investments, side projects)
- Affects income potential and financial rewards
- Gold multiplier = 1.0 + (WEALTH × 0.1)

### 4. **SOCIAL** (Relationships & Communication)
- Governs relationship quests (family time, friends, networking, community)
- Affects ally assistance and collaboration benefits
- Unlock multiplayer features at SOCIAL ≥ 50

### 5. **DISCIPLINE** (Willpower & Consistency)
- Governs all quest completion and streak maintenance
- Affects XP multiplier for completing difficult quests
- XP multiplier = 1.0 + (DISCIPLINE × 0.05)

**Stat Growth:**
- Each quest completed grants 5-25 points to relevant stats
- Bonus points (2x multiplier) for **daily** quest completions
- Bonus points (5x multiplier) for **weekly** quest streaks
- Every 100 stat points = 1 SOUL POINT (used for cosmetics/perks)

---

## ⚔️ Quest & Mission System

### Quest Types

**Daily Quests** (30 min - 2 hours)
- Small, achievable tasks (exercise, study, one productive task)
- XP Reward: 50-150 XP
- Streak bonuses: 3-day streak = 1.5x XP, 7-day = 2x XP, 30-day = 3x XP
- Example: "Complete a 30-minute workout" → Body +15

**Weekly Quests** (2-8 hours)
- Larger commitments (finish a project, deep learning session, relationship milestone)
- XP Reward: 200-500 XP
- Example: "Finish project milestone" → Wealth +20, Discipline +10

**Boss Missions** (Ongoing - 30+ days)
- Long-term life goals (save $5000, write a book, learn a language)
- Epic rewards upon completion
- Broken into milestones for progress visibility
- XP Reward: 1000-5000 XP + Special Loot

**Habit Quests** (Daily repeating)
- Flexible daily routines (meditate, drink water, read)
- Tiny XP (10-20) but perfect for streaks
- Rarity: COMMON

### Quest Rarity & Difficulty

| Rarity | Color | Difficulty | XP Multiplier | Example |
|--------|-------|-----------|---------------|---------|
| COMMON | Gray | ⭐ | 1x | Drink 8 glasses of water |
| UNCOMMON | Green | ⭐⭐ | 1.5x | 30-min focused work session |
| RARE | Blue | ⭐⭐⭐ | 2x | Deep workout or learn new skill |
| EPIC | Purple | ⭐⭐⭐⭐ | 2.5x | Finish a major project |
| LEGENDARY | Gold | ⭐⭐⭐⭐⭐ | 3x | Complete a boss mission |

---

## 🏆 Leveling & Progression

### XP to Level Formula
```
XP_Required(Level N) = 100 × N × (1.1 ^ N)
```
- Level 1→2: 110 XP
- Level 5→6: 640 XP
- Level 10→11: 2,594 XP
- Level 30→31: 342,894 XP

### Level Milestones & Unlocks

| Level | Unlock | Reward |
|-------|--------|--------|
| 1 | Game Start | Profile Screen |
| 5 | Daily Streaks | Streak Tracker Widget |
| 10 | Secondary Stats | Detailed Stats Dashboard |
| 15 | Zones | Life Zone Selection (Body, Mind, Wealth, Social) |
| 20 | Boss Missions | First Boss Mission Slot |
| 25 | Cosmetics | Character Customization (Appearance) |
| 30 | Achievements | Achievement System + Badges |
| 50 | Perks | First Perk Point (upgrade stats faster) |
| 100 | Legend Status | "Legendary" title + exclusive cosmetics |

---

## 🗺️ Life Zones (Game Worlds)

Each zone represents a major life domain. Think of them as separate "game worlds" to explore:

### 1. **THE BODY REALM**
- Theme: Fantasy fantasy with health/athletic imagery
- Quests: Workouts, nutrition, sleep, hygiene
- Boss: "The Sloth Dragon" - overcome laziness
- Leaderboard: Most steps, best streak, fitness level

### 2. **THE MIND CITADEL**
- Theme: Mystical library/wizard tower
- Quests: Study sessions, meditation, skill-building, creativity
- Boss: "The Fog of Confusion" - master a complex topic
- Leaderboard: Study hours, books read, skills learned

### 3. **THE WEALTH GUILD**
- Theme: Merchant's marketplace/gold mines
- Quests: Work tasks, side projects, savings goals
- Boss: "The Dragon of Debt" - reach financial milestone
- Leaderboard: Income, savings, projects completed

### 4. **THE SOCIAL NEXUS**
- Theme: Tavern/village gathering
- Quests: Quality time, networking, community involvement
- Boss: "The Isolation Tower" - strengthen relationships
- Leaderboard: Connections made, relationships strengthened

### 5. **THE DISCIPLINE NEXUS** (Meta Zone)
- Theme: Zen temple/dojo
- Quests: Multi-domain streak challenges
- Boss: "The Void of Inconsistency" - maintain 100-day streak
- Special: Cross-zone bonuses, rare cosmetics

---

## 🎁 Rewards System

### Experience & Currency

**XP (Experience Points)**
- Primary progression currency
- Earned from all quest completions
- Multiplied by Discipline stat

**GOLD** (Virtual Currency)
- Earned from wealth-related quests
- Can buy cosmetics, perks, or save goals
- Multiplied by Wealth stat
- Displayed with $ symbol

**SOUL POINTS** (Premium Currency)
- Earned at every 100 stat points in any stat
- Use for exclusive cosmetics or permanent perks
- Hard to earn, feels special

### Loot Tables (Random Drops)

**Common Drops (40%)**
- +10 XP
- +5 GOLD
- Consumables (potions that boost next quest)

**Uncommon Drops (30%)**
- +50 GOLD
- Cosmetic item (color palette, emote)
- Stat boost potion (+15 to one stat for 1 quest)

**Rare Drops (20%)**
- +150 GOLD
- Character customization piece (new profile avatar, title)
- Perk (permanent 5% stat boost)

**Legendary Drops (10%)**
- Boss Mission completion
- Exclusive cosmetic
- +1 SOUL POINT

---

## 📊 UI Screens (Game Interface)

### 1. **HOME SCREEN** (Main Hub)
```
┌─────────────────────────────┐
│       CHARACTER PORTRAIT     │
│     [Level 12] ████░ XP    │
│                             │
│  DAILY QUEST PREVIEW        │
│  ┌─────────────────────┐   │
│  │ 🏃 Complete Workout │   │
│  │ 🧠 Meditate 10min  │   │
│  │ 💼 Work 3 hrs      │   │
│  └─────────────────────┘   │
│                             │
│  STATS AT A GLANCE         │
│  Body: ████░  Mind: ████░  │
│  Wealth: ███░░  Social: ██░ │
│  Discipline: █████          │
│                             │
│ [🗺️ ZONES] [📜 QUESTS] [👤 PROFILE] │
└─────────────────────────────┘
```

### 2. **QUEST LOG** (Active Missions)
```
┌─────────────────────────────┐
│       📜 QUEST LOG          │
├─────────────────────────────┤
│ ACTIVE QUESTS               │
│ ┌─────────────────────────┐ │
│ │ [EPIC] Finish Project   │ │
│ │ Progress: ████░░░ 40%   │ │
│ │ XP: 500 | Deadline: 5d  │ │
│ └─────────────────────────┘ │
│                             │
│ ┌─────────────────────────┐ │
│ │ [UNCOMMON] Study Math   │ │
│ │ Progress: ██████░ 75%   │ │
│ │ XP: 150 | Deadline: 2d  │ │
│ └─────────────────────────┘ │
│                             │
│ AVAILABLE QUESTS            │
│ 🏃 Body Quests (12)        │
│ 🧠 Mind Quests (8)         │
│ 💼 Wealth Quests (5)       │
│ 👥 Social Quests (10)      │
│                             │
│ [MARK COMPLETE] [DETAILS]   │
└─────────────────────────────┘
```

### 3. **ZONE MAP** (World Selection)
```
┌─────────────────────────────┐
│    🗺️ LIFE ZONES - WORLDS   │
├─────────────────────────────┤
│                             │
│  ┌──────────┐  ┌──────────┐│
│  │ 🏋️ BODY  │  │ 🧠 MIND  ││
│  │ Level 8  │  │ Level 6  ││
│  │████░░░░░ │  │██░░░░░░░ ││
│  └──────────┘  └──────────┘│
│                             │
│  ┌──────────┐  ┌──────────┐│
│  │💰 WEALTH │  │👥 SOCIAL ││
│  │ Level 7  │  │ Level 5  ││
│  │███░░░░░░ │  │██░░░░░░░ ││
│  └──────────┘  └──────────┘│
│                             │
│  ┌──────────────────────────┐│
│  │ 🎯 DISCIPLINE NEXUS      ││
│  │ Streak Bonuses & Perks   ││
│  │ Level 12 across all      ││
│  └──────────────────────────┘│
│                             │
│ [SELECT ZONE] [LEADERBOARD] │
└─────────────────────────────┘
```

### 4. **CHARACTER PROFILE** (Stats & Info)
```
┌─────────────────────────────┐
│    👤 CHARACTER PROFILE     │
├─────────────────────────────┤
│                             │
│  [Avatar] The Consistent    │
│  Level: 12 | Exp: 3,450    │
│                             │
│  CORE STATS                 │
│  🔴 BODY       45 (████░)   │
│  🧠 MIND       38 (███░░)   │
│  💰 WEALTH     42 (████░)   │
│  👥 SOCIAL     31 (███░░)   │
│  ⚡ DISCIPLINE 52 (█████░)   │
│                             │
│  MILESTONES & ACHIEVEMENTS  │
│  🏅 7-Day Streak (Body)     │
│  🏅 30-Day Streak (Discipline) │
│  🏅 1 Boss Mission Complete │
│                             │
│  LIFETIME STATS             │
│  Total XP Earned: 15,234    │
│  Quests Completed: 156      │
│  Gold Earned: $12,450       │
│  Soul Points: 3             │
│                             │
│ [CUSTOMIZE] [PERKS] [BADGES]│
└─────────────────────────────┘
```

### 5. **QUEST DETAIL & COMPLETION**
```
┌─────────────────────────────┐
│   ⚔️ QUEST COMPLETION       │
├─────────────────────────────┤
│                             │
│  [EPIC] Finish Project      │
│  "Complete Q1 Deliverable"  │
│                             │
│  ✅ QUEST COMPLETE!         │
│                             │
│  REWARDS EARNED:            │
│  ✨ +500 XP                │
│  💰 +$250 Gold             │
│  🔴 BODY +25 pts           │
│  ⚡ DISCIPLINE +15 pts      │
│                             │
│  STREAK BONUS:              │
│  7-Day Consistency ✨       │
│  XP Bonus: +100 XP          │
│                             │
│  ⭐ LOOT DROP ⭐            │
│  "Golden Achievement Badge" │
│  (Rare Cosmetic)            │
│                             │
│  [CELEBRATE] [NEXT QUEST]   │
└─────────────────────────────┘
```

### 6. **LEADERBOARD** (Social Competition)
```
┌─────────────────────────────┐
│    🏆 ZONE LEADERBOARD      │
│     (Body Realm)            │
├─────────────────────────────┤
│                             │
│ 1. 🥇 [You] - Level 12     │
│    Current Streak: 7 days   │
│    Total XP: 15,234         │
│                             │
│ 2. 🥈 Alex - Level 11       │
│    Current Streak: 12 days  │
│                             │
│ 3. 🥉 Jamie - Level 10      │
│    Current Streak: 3 days   │
│                             │
│ 4. Sam - Level 9            │
│    Current Streak: 2 days   │
│                             │
│ [VIEW FRIENDS] [STATS]      │
└─────────────────────────────┘
```

---

## 🎨 Visual Design Direction

### Color Palette
- **Gold/Amber**: Primary accent (XP, rewards, highlights)
- **Deep Purple/Dark Blue**: Background (game atmosphere)
- **Neon Green**: Positive feedback (XP gain, streaks)
- **Crimson Red**: Challenges/Boss missions
- **Cyan**: Social/Collaboration features
- **Stat Colors**:
  - 🔴 BODY: Red
  - 🧠 MIND: Blue
  - 💰 WEALTH: Gold
  - 👥 SOCIAL: Cyan
  - ⚡ DISCIPLINE: Purple

### Typography
- **Headers**: Bold, large, game-like font (e.g., "Space Mono" or "Press Start 2P" for retro vibe)
- **Body**: Clean, readable sans-serif
- **Accent**: Monospace for stat numbers and XP values

### Animations & Feedback
- **XP Gained**: Floating "+50 XP" animation upward with scale-up
- **Level Up**: Screen shake + triumphant sound + confetti effect
- **Quest Completion**: Satisfying fill animation on progress bar
- **Stat Boost**: Brief glow effect on stat number
- **Defeat/Failure**: Gentle shake, no harsh red—frame as "mission objective failed"

---

## ⚙️ Game Balancing Principles

1. **No Punishment** - Missing quests = "objectives failed," not permanent penalties
2. **Consistency Rewarded** - Streaks are the true path to power
3. **Flexible Difficulty** - Players create their own quests; difficulty scales naturally
4. **Visible Progress** - Every action moves a bar somewhere; players see growth
5. **Attainable Goals** - Level 100 should take ~1 year of consistent play
6. **Social Encouragement** - Leaderboards compare, not shame

---

## 🔄 Meta Systems

### Perk System
Unlock perks by reaching level 50+. Examples:
- **"Morning Person"**: +10% XP for morning quests
- **"Flow State"**: +15% XP for quests over 30 min
- **"Momentum"**: +25% XP when maintaining 7+ day streak
- **"Mentor"**: Invite friends, receive helper bonuses

### Cosmetics Shop
- Character skins (different art styles)
- Colored stat bars
- Custom titles
- Achievement badges
- Special emotes/reactions

### Social Features (Optional Phase 2)
- View friends' profiles
- Leaderboards by zone, overall level, streak
- Guilds (friend groups working on shared goals)
- Cooperative quests (multi-player challenges)

---

## 📱 Technology Stack

- **Framework**: Flutter (iOS/Android/Web)
- **State Management**: Provider / Riverpod
- **Local Storage**: Hive / SQLite
- **Animations**: Flutter animation API + Flare/Rive
- **Audio**: SoundPool / Just Audio
- **Data Persistence**: Local JSON/database (can integrate cloud sync later)

---

## 🚀 Development Roadmap

**Phase 1 (MVP)**
- Core stats & XP system
- Quest creation & completion
- Home screen + Quest log
- Profile screen

**Phase 2**
- Zone selection system
- Leaderboards (local only)
- Cosmetics store
- Perk system

**Phase 3**
- Boss missions with milestones
- Advanced streak mechanics
- Social features
- Cloud sync & backup

---

## 📋 Next Steps

1. Implement core models (Character, Quest, Stat, Achievement)
2. Build state management layer
3. Create animated UI components (bars, progress, rewards)
4. Develop quest tracking & completion logic
5. Design and implement home screen
6. Add persistence layer
7. Polish with animations and audio feedback

---

**Remember**: This is a game first, a productivity tool second. Every interaction should feel rewarding and fun. The goal is to make the player feel like the hero of their own story.
