# 🎮 LIFE RPG - Quick Start Guide

## ⚡ Get Started in 2 Minutes

### 1. **Run the App**
```bash
cd /Users/tampanberani/work/flutter/game_of_life
flutter run -d chrome
```

### 2. **Create Your First Quest**
Go to **Quests** tab:
- **Title**: "Morning Workout"  
- **Stat Zone**: Body
- **Rarity**: Uncommon
- **Base XP**: 100
- **Base Gold**: 20
- Click **Create Quest**

### 3. **Complete the Quest**
- Tap **Complete Quest**
- See rewards pop-up with:
  - ✨ Total XP earned (with multipliers)
  - 💰 Gold earned
  - 📊 Stats gained
  - 🎉 Level up (if you earned enough XP)

### 4. **Check Progress**
- **Home tab**: See character stats and streaks
- **Profile tab**: View achievements

---

## 📊 Example Quest Rewards

### Scenario 1: Simple Quest
```
Title: "Read for 30 min"
Stat: Mind
Rarity: Common
Base XP: 50
Base Gold: 10

Completion gives:
- XP: 50 × 1 (common) × 1.0 (no discipline) × 1.0 (no streak) = 50 XP
- Gold: 10 × 1.0 (no wealth) = 10 Gold
- Stats: +5 Mind
```

### Scenario 2: Epic Quest with Bonuses
```
Title: "Complete Major Project"
Stat: Mind
Rarity: Epic
Base XP: 500
Base Gold: 100

With bonuses:
- 50 Discipline points = 1.25x multiplier
- 7-day streak = 2.0x multiplier
- Rarity Epic = 3.0x multiplier

Final XP: 500 × 3 × 1.25 × 2.0 = 3,750 XP! 🎊
```

---

## 🎯 Tips & Tricks

### ⭐ Maximize XP Gains
1. **Keep your streak alive** - Complete 1 quest every day
2. **Build discipline** - Discipline multiplier increases XP by 5% per point
3. **Use rarity wisely** - Epic/Legendary quests give 3x rewards
4. **Combine with wealth** - Wealth multiplier gives 10% per point for gold

### 📈 Stat Growth Strategy
- **Body**: Fitness, sports, health activities
- **Mind**: Learning, reading, problem-solving  
- **Wealth**: Earning money, saving, investments
- **Social**: Making friends, helping others, networking
- **Discipline**: Showing up, consistency, habits

### 🔥 Streak Benefits
| Streak Length | XP Multiplier |
|---|---|
| 1-2 days | 1.0x |
| 3 days | 1.5x |
| 7 days | 2.0x |
| 14 days | 2.25x |
| 30+ days | 3.0x |

---

## 🎮 Gameplay Loop

```
Every Day:
1. Create quests for today's goals
2. Complete quests throughout the day
3. Earn XP, Gold, and Stat points
4. Watch your character grow
5. Unlock achievements
6. Progress toward next level

Every Week:
- Review progress
- Create bigger "weekly" quests
- Check streak bonus
- Aim for new achievements

Every Month:
- Celebrate streaks
- Review character stats
- Set new long-term goals
```

---

## 🏆 Achievement Examples

Achievements auto-unlock when conditions are met:

| Achievement | Condition | Reward |
|---|---|---|
| "First Steps" | Complete 1 quest | Recognition |
| "On Fire 🔥" | 3-day streak | +1.5x XP multiplier |
| "Consistency" | 30-day streak | +3.0x XP multiplier |
| "Level 10" | Reach level 10 | Milestone |
| "Master of Mind" | 100 Mind points | Recognition |

---

## 💾 Your Data is Saved!

After completing a quest, these are saved automatically:
- ✅ Character XP and level
- ✅ All 5 stats
- ✅ Gold and soul points
- ✅ Streak information
- ✅ All quests and their status
- ✅ Achievements unlocked

**Everything persists even if you close the app!**

---

## 🎨 Stat Emojis & Colors

| Stat | Emoji | Color |
|---|---|---|
| Body | 🔴 | Red |
| Mind | 🧠 | Blue |
| Wealth | 💰 | Gold |
| Social | 👥 | Cyan |
| Discipline | ⚡ | Purple |

---

## 🚀 Advanced Usage

### Create Different Quest Types

**Daily Quest** (Quick wins)
```
- Title: "30-min walk"
- Rarity: Common
- XP: 50-100
- Purpose: Build streak
```

**Weekly Quest** (Bigger goals)
```
- Title: "Complete project milestone"
- Rarity: Rare
- XP: 300-500
- Purpose: Major progress
```

**Boss Quest** (Epic challenges)
```
- Title: "Launch new business"
- Rarity: Epic/Legendary
- XP: 1000+
- Purpose: Life-changing goals
```

---

## 🐛 Quick Fixes

**App not starting?**
```bash
flutter clean
flutter pub get
flutter run -d chrome
```

**Want to reset progress?**
Comment out the load code in `main.dart` lines 16-31, or manually delete the Hive database.

**Data not saving?**
Make sure:
1. Quest completion shows reward dialog
2. You see "Saved!" message (if added)
3. App doesn't crash on completion

---

## 📱 Supported Platforms

- ✅ **Web** (Chrome, Firefox, Safari)
- ✅ **Android** (phones & tablets)
- ✅ **iOS** (iPhones & iPads)
- ✅ **Windows** (desktop)
- ✅ **macOS** (desktop)
- ✅ **Linux** (desktop)

Run with:
```bash
flutter run -d chrome     # Web
flutter run -d android    # Android
flutter run -d ios        # iOS
```

---

## 📖 More Information

- See `QUEST_SYSTEM_GUIDE.md` for complete feature list
- See `GAME_DESIGN_DOCUMENT.md` for game mechanics
- See `UI_UX_SPECIFICATION.md` for design details
- See `QUICK_REFERENCE.md` for formulas

---

## ✨ What Makes This Special

This isn't just a to-do app. It's a **game** designed to:
- 🎮 Make productivity feel like RPG advancement
- 🏆 Reward consistency with streak multipliers
- 📈 Show visible progress through stats and levels
- 🎯 Keep you motivated with achievements
- 💾 Remember your progress always

**Your real-life growth IS your character's growth.** 

Now go create quests and level up! 🚀✨
