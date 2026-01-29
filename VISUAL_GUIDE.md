# LIFE RPG - Visual Game Design Reference

## 🎮 Game World Map

```
┌─────────────────────────────────────────────────────────┐
│                    LIFE RPG WORLD                       │
│                                                         │
│     ╔════════════╗              ╔════════════╗         │
│     ║ THE BODY   ║              ║  THE MIND  ║         │
│     ║ REALM 🏋️   ║              ║ CITADEL 🧠 ║         │
│     ║ Level: 8   ║              ║ Level: 6   ║         │
│     ║ Stats: 45  ║              ║ Stats: 38  ║         │
│     ╚════════════╝              ╚════════════╝         │
│                                                         │
│  THE CENTER OF POWER (Character Level 12)              │
│                   ╔══════════════╗                      │
│                   ║ DISCIPLINE   ║                      │
│                   ║ NEXUS ⚡     ║                      │
│                   ║ Level: 12    ║                      │
│                   ║ All Bonuses  ║                      │
│                   ╚══════════════╝                      │
│                                                         │
│     ╔════════════╗              ╔════════════╗         │
│     ║ THE WEALTH ║              ║  THE       ║         │
│     ║ GUILD 💰   ║              ║ SOCIAL 👥  ║         │
│     ║ Level: 7   ║              ║ Level: 5   ║         │
│     ║ Stats: 42  ║              ║ Stats: 31  ║         │
│     ╚════════════╝              ╚════════════╝         │
│                                                         │
│          Your Quest Awaits → Complete Missions         │
│          Build Your Streak → Increase Multipliers      │
│          Level Up → Unlock New Abilities               │
│          Become Legend → Achieve Master Status         │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

---

## 🎬 Screen Flow Diagram

```
MAIN HUB (Home)
    ├─→ Character Card
    │   └─→ [Tap] → Profile Screen
    │
    ├─→ Daily Quest Preview
    │   ├─→ [Accept] → Quest Log Screen
    │   └─→ [Complete] → Reward Popup
    │
    ├─→ Bottom Navigation
    │   ├─→ Home (current)
    │   ├─→ Quests → Quest Log Screen
    │   ├─→ Zones → Zone Map Screen
    │   └─→ Profile → Profile Screen

QUEST LOG SCREEN
    ├─→ Filter by Type (Daily/Weekly/Boss/Habit)
    ├─→ List All Quests
    │   └─→ [Tap] → Quest Detail
    ├─→ [Accept Quest] → Activate in Home
    └─→ [Complete Quest] → Reward Popup

PROFILE SCREEN
    ├─→ Character Header
    │   └─→ [Customize] → Cosmetics Shop
    ├─→ Core Stats Display
    ├─→ Achievements Grid
    │   └─→ [Tap] → Achievement Details
    └─→ Lifetime Statistics

ZONE MAP SCREEN
    ├─→ 5 Zone Cards
    │   ├─→ [Select] → Zone Detail
    │   └─→ Shows: Level, Progress, Quests
    ├─→ Leaderboard
    │   └─→ Zone Ranking
    └─→ Boss Mission Status

REWARD POPUP (Modal)
    ├─→ Animation Sequence
    │   ├─→ Quest Completion Message
    │   ├─→ XP Gain Animation
    │   ├─→ Stat Increases
    │   ├─→ Streak Bonus
    │   └─→ Loot Drop
    └─→ [Continue] → Return to Hub
```

---

## 📊 XP Progression Chart

```
    Level Up Milestones
    
    Level 100 ─────────────────────────────────── ~1 Year
    Level 50  ──────────────────── ~3 Months     Legendary!
    Level 30  ─────────────── ~2 Months          Achievements
    Level 25  ────────────── ~1.5 Months         Customization
    Level 20  ──────────────~ 1 Month            Boss Missions
    Level 15  ─────────── ~3 Weeks               Zones
    Level 10  ──────── ~ 2 Weeks                 Advanced Stats
    Level 5   ──────~ 1 Week                     Streak Tracker
    Level 1   ─ Start                            Beginning
    
    ┌─────────┬────────────────────────────────────────┐
    │ Level   │ XP Required    │ Time (Daily Quests) │
    ├─────────┼────────────────────────────────────────┤
    │ 1→2     │ 110 XP         │ 1 day               │
    │ 5→6     │ 643 XP         │ 4 days              │
    │ 10→11   │ 2,594 XP       │ 17 days             │
    │ 20→21   │ 42,052 XP      │ 280 days            │
    │ 30→31   │ 342,894 XP     │ 2,286 days (~6 mo)  │
    │ 50→51   │ 27.2M XP       │ ~1 year             │
    │ 100→101 │ 10B+ XP        │ ~5 years            │
    └─────────┴────────────────────────────────────────┘
```

---

## 🎨 Color Palette Reference

```
PRIMARY COLORS
══════════════════════════════════════════════════════════

    #FBBF24
    ████████████████  ← GOLD/AMBER (Rewards, XP, Highlights)
    Highlights: ████  (Brighter)
    Shadow: ████      (Darker)

    #1F2937
    ████████████████  ← PURPLE DARK (Primary Background)
    Used for: Main BG, cards, containers

    #111827
    ████████████████  ← PURPLE DARKER (Secondary Background)
    Used for: Overlays, deep elements


STAT COLORS
══════════════════════════════════════════════════════════

    🔴 #EF4444 ████████████████  BODY (Red)
    🧠 #3B82F6 ████████████████  MIND (Blue)
    💰 #FBBF24 ████████████████  WEALTH (Gold)
    👥 #06B6D4 ████████████████  SOCIAL (Cyan)
    ⚡ #A855F7 ████████████████  DISCIPLINE (Purple)


SEMANTIC COLORS
══════════════════════════════════════════════════════════

    ✅ #22C55E ████████████████  SUCCESS (Green)
    ⚠️  #F97316 ████████████████  WARNING (Orange)
    ❌ #DC2626 ████████████████  ERROR (Red)
    ℹ️  #3B82F6 ████████████████  INFO (Blue)
```

---

## 🏆 Achievement Unlock Flow

```
Progress → Check Condition → Unlock → Notify → Display Badge

Examples:

Level-Based:
Level 5  → Show "Novice" Badge       🌱
Level 10 → Show "Adventurer" Badge   ⚔️
Level 100 → Show "Legend" Badge      ⭐

Streak-Based:
3-day    → Show "On Fire" Badge      🔥
7-day    → Show "Unstoppable" Badge  ⚡
30-day   → Show "The Consistent"     💎
100-day  → Show "The Immortal"       ✨

Stat-Based:
BODY 100  → Show "Iron Body" Badge   💪
MIND 100  → Show "Wise" Badge        🧩
Wealth 100 → Show "The Wealthy"      🤑
SOCIAL 100 → Show "The Connected"    🤝

Combo:
All Stats 200 → Show "Balanced Life" ☯️
```

---

## 🎯 Quest Reward Tiers

```
COMMON QUESTS (Easiest)
⚪ Rarity Multiplier: 1.0x
📝 Example: "Drink 8 glasses of water"
🎁 Reward: 50 XP + 5 BODY
⏱️  Duration: 1-5 minutes
🔁 Repeating: Yes (daily habit)

UNCOMMON QUESTS
🟢 Rarity Multiplier: 1.5x
📝 Example: "Complete 30-min workout"
🎁 Reward: 150 XP + 15 BODY + 5 DISCIPLINE
⏱️  Duration: 30 minutes
🔁 Repeating: Yes (daily)

RARE QUESTS
🔵 Rarity Multiplier: 2.0x
📝 Example: "Learn new skill for 2 hours"
🎁 Reward: 300 XP + 20 MIND
⏱️  Duration: 2 hours
🔁 Repeating: No (weekly)

EPIC QUESTS
🟣 Rarity Multiplier: 2.5x
📝 Example: "Finish major project"
🎁 Reward: 500 XP + 25 WEALTH + 15 DISCIPLINE
⏱️  Duration: 3-8 hours
🔁 Repeating: No (special)

LEGENDARY QUESTS
🟡 Rarity Multiplier: 3.0x
📝 Example: "Complete 30-day boss mission"
🎁 Reward: 2000+ XP + 50 mixed stats + Exclusive loot
⏱️  Duration: 30+ days
🔁 Repeating: No (one-time)
```

---

## 📈 Stat Growth Visualization

```
BODY Stat Growth Timeline
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Day 1:    BODY: 10 pts  ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░
Day 8:    BODY: 35 pts  █████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░
Day 15:   BODY: 60 pts  ██████████░░░░░░░░░░░░░░░░░░░░░░░░░░
Day 30:   BODY: 100 pts ███████████████████░░░░░░░░░░░░░░░░░░
Day 60:   BODY: 200 pts ██████████████████████████████░░░░░░░░
Day 180:  BODY: 350 pts ████████████████████████████████████░░░░

Progress Markers:
• 100 pts = First Soul Point ✨
• 200 pts = Iron Body Achievement 💪
• Daily streaks = 2x multiplier 🔥


DISCIPLINE Multiplier Effect Over Time
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Base Quest XP: 150 (uncommon)

Day 1 (Discipline 10):
    150 XP × 1.0 multiplier = 150 XP total

Day 30 (Discipline 50):
    150 XP × 1.025 multiplier = 154 XP total

Day 60 (Discipline 100):
    150 XP × 1.05 multiplier = 158 XP total

Day 180 (Discipline 200):
    150 XP × 1.10 multiplier = 165 XP total

The more disciplined you are, the more efficient your XP!
```

---

## 🎮 Streak Multiplier Progression

```
DAY-BY-DAY BREAKDOWN
═══════════════════════════════════════════════════════

Day 1:    🔲 1.0x XP (Just starting)
Day 2:    🔲 1.0x XP (Building momentum)
Day 3:    🔥 1.5x XP (3-day streak! 🎉)
Day 4:    🔥 1.5x XP (On fire!)
...
Day 7:    ⚡ 2.0x XP (Unstoppable! 🎊)
Day 8-13: ⚡ 2.0x XP (Maintaining power)
Day 14:   ⚡ 2.25x XP (2-week champion!)
Day 15-29: ⚡ 2.25x XP (Legendary streak building)
Day 30:   💎 3.0x XP (MASTER! 🏆✨)
Day 31+:  💎 3.0x XP (Maximum power unlocked)


VISUAL STREAK DISPLAY
═══════════════════════════════════════════════════════

Current Streak: 7 days
🔥🔥🔥🔥🔥🔥🔥 (7 consecutive emojis)
2.0x XP Multiplier Active!
Next Milestone: 30-day (3.0x) in 23 days 🎯


EXAMPLE: Quest Completion with Streak Bonus
═══════════════════════════════════════════════════════

Base XP: 100
Rarity Multiplier: 2.0x (Rare)
Streak Multiplier: 2.0x (7-day streak)
Discipline Multiplier: 1.05x (100 DISCIPLINE points)

Calculation:
100 × 2.0 × 2.0 × 1.05 = 420 XP 🌟

That's 4.2x base XP! Consistency pays!
```

---

## 🎬 Animation Sequences

```
QUEST COMPLETION CELEBRATION
═══════════════════════════════════════════════════════

Frame 1:    ✨ QUEST COMPLETE! ✨
            [Fade in, scale: 0.8→1.0, 300ms]

Frame 2:    +100 XP
            [Float up, scale: 1.0→1.2, color: green]

Frame 3:    💪 +15 BODY
            [Glow effect, scale pulse]

Frame 4:    🎊 STREAK: 7 DAYS
            [Fire emoji bounces, 🔥→ 🔥→ 🔥]

Frame 5:    ⭐ RARE LOOT DROP ⭐
            [Card flips in, scale: 0.0→1.0, rotate]

Frame 6:    LEVEL UP! (if triggered)
            [Screen shake, confetti falls, sound plays]


PROGRESS BAR ANIMATION
═══════════════════════════════════════════════════════

Before:     [████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░] 20%
            Duration: 500ms, Linear
After:      [██████████░░░░░░░░░░░░░░░░░░░░░░░░░░] 30%

Smooth fill animation with counter:
    Starts at: 20
    Ends at: 30
    Duration: 500ms, EaseInOut

Result: Feels satisfying and rewarding


STAT BAR UPDATE
═══════════════════════════════════════════════════════

🔴 BODY: 45
    [███████░░░░░░░░░░░░]

Update: +15 points

Animation:
    1. Bar fills slightly (800ms)
    2. Number animates: 45 → 60
    3. Brief glow effect on bar
    4. Small "+" appears and floats up

Result:
🔴 BODY: 60
    [██████████░░░░░░░░░░]
```

---

## 🏅 Achievement Display

```
ACHIEVEMENT UNLOCK ANIMATION
═══════════════════════════════════════════════════════

[Hidden] Badge not shown initially

Action: Reach 7-day streak

System:
    1. Check condition: currentStreak >= 7 ✓
    2. Mark achievement as unlocked
    3. Trigger animation sequence:
        ├─ Badge appears (scale: 0→1.2, 600ms)
        ├─ Achievement name fades in
        ├─ Description shows
        ├─ Sound effect plays (celebratory chime)
        └─ Toast notification: "Achievement Unlocked!"

Result: User sees beautiful badge with celebration


ACHIEVEMENT CATEGORIES
═══════════════════════════════════════════════════════

🌱 PROGRESSION (Unlocked by leveling)
├─ Novice (Level 5)
├─ Adventurer (Level 10)
├─ Champion (Level 25)
├─ Hero (Level 50)
└─ Legend (Level 100)

🔥 STREAKS (Unlocked by consistency)
├─ On Fire (3-day)
├─ Unstoppable (7-day)
├─ The Consistent (30-day)
└─ The Immortal (100-day)

📜 QUESTS (Unlocked by completing quests)
├─ Quest Taker (10 completed)
├─ Quest Master (50 completed)
└─ The Accomplished (100 completed)

⭐ STATS (Unlocked by stat growth)
├─ Iron Body (BODY 100)
├─ Wise (MIND 100)
├─ The Wealthy (WEALTH 100)
├─ The Connected (SOCIAL 100)
└─ The Disciplined (DISCIPLINE 100)

☯️ LEGENDARY (Special combinations)
└─ Balanced Life (All stats 200+)
```

---

## 💰 Currency & Rewards

```
GOLD ECONOMY
═══════════════════════════════════════════════════════

Earned From:        Amount:             Multiplier:
Daily Quests        25-50 gold          1.0x base
Weekly Quests       100-250 gold        1.0x base
Wealth Quests       50-200 gold         × Wealth stat
Boss Missions       500-2000 gold       2-3x

Example Earning:
    Base Wealth Quest: 100 gold
    Wealth Stat: 100 points
    Multiplier: 1.0 + (100 × 0.1)/100 = 1.10x
    Final: 100 × 1.10 = 110 gold 💰

Uses:
    Cosmetics (50-500 gold each)
    Perks (100-1000 gold each)
    Cosmetic bundles (250-5000 gold)


SOUL POINTS (Premium Currency)
═══════════════════════════════════════════════════════

Generation:
    • Earned: 1 per 100 stat points
    • BODY 0-99: 0 points
    • BODY 100-199: 1 point ✨
    • BODY 200+: 2 points ✨
    • Total possible: 10+ points

Uses:
    Exclusive cosmetics (1-5 per item)
    Battle pass (5 per season)
    Permanent perks (2-3 per perk)
    Special titles (1-2 per title)

Example Timeline:
    Day 30: First 100 BODY → 1st Soul Point
    Day 90: 200 BODY, 100 MIND → 3rd Soul Point
    Day 180: 300+ across stats → 8-10 Soul Points
    
Result: Year-long players get ~10-15 cosmetic items!


LOOT DROP SYSTEM
═══════════════════════════════════════════════════════

Common Drops (40% chance):
    • +10 XP bonus
    • +5 gold bonus
    • Experience potion (next quest +25% XP)

Uncommon Drops (30% chance):
    • +50 gold
    • Cosmetic: New color palette
    • Stat boost potion (+15 to stat for 1 quest)

Rare Drops (20% chance):
    • +150 gold
    • Cosmetic: Character appearance
    • New title unlock
    • Perk: Permanent +5% stat growth

Legendary Drops (10% chance):
    • Boss mission available
    • Exclusive cosmetic
    • +1 Soul Point
    • Special achievement
```

---

## 📊 UI Component Reference

```
XP BAR COMPONENT
═══════════════════════════════════════════════════════

    Experience
    [████████░░░░░░░░░░░░░░░░░░░░░░░░░░░░]
    1,234 / 2,456 XP

    • 16dp height
    • Gold fill color
    • Animated updates (800ms)
    • Shows percentage
    • Responsive width


STAT BAR COMPONENT
═══════════════════════════════════════════════════════

    🔴 BODY                                    45/100
    [██████████░░░░░░░░░░░░░░░░░░░░░░░░░░░░]

    • 12dp height
    • Stat-specific color
    • Shows value
    • Smooth animations
    • Responsive to updates


LEVEL DISPLAY COMPONENT
═══════════════════════════════════════════════════════

    ╔══════════════════════════╗
    ║        LEVEL             ║
    ║                          ║
    ║          12              ║
    ║                          ║
    ║ [██████░░░░░░░░░░░░░░]  ║
    ╚══════════════════════════╝

    • Gradient background (amber)
    • Shadow effect
    • Scales on level up
    • XP progress bar inside
    • 120-180dp size


STREAK DISPLAY COMPONENT
═══════════════════════════════════════════════════════

    ┌─────────────────────────┐
    │         🔥              │
    │                         │
    │    STREAK: 7 DAYS       │
    │    Best: 23 DAYS        │
    └─────────────────────────┘

    • Orange border
    • Fire emoji bounces
    • Shows current + best
    • Responsive size
    • Updates daily
```

---

This visual guide should help you understand the complete game design at a glance!
