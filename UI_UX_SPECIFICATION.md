# LIFE RPG - UI/UX Design Specification

## 📱 Screen Layouts & Component Breakdown

This document provides detailed UI/UX specifications for all major screens in the LIFE RPG application.

---

## 1. HOME SCREEN (Main Hub)

### Layout Structure
```
┌─────────────────────────────────┐
│  Top Gradient Bar               │
│  🌙 [Settings] [Inventory]     │
├─────────────────────────────────┤
│                                 │
│  ╔═══════════════════════════╗  │
│  ║  CHARACTER CARD           ║  │
│  ║  [Avatar Portrait]        ║  │
│  ║  "The Consistent"         ║  │
│  ║  Level 12                 ║  │
│  ║  ████░ 45% to Level 13   ║  │
│  ╚═══════════════════════════╝  │
│                                 │
│  QUICK STATS                    │
│  🔴 BODY     ██░░░ 45          │
│  🧠 MIND     ███░░ 38          │
│  💰 WEALTH   ███░░ 42          │
│  👥 SOCIAL   ██░░░ 31          │
│  ⚡ DISCIPLINE████░ 52          │
│                                 │
│  🔥 STREAK: 7 days             │
│  💰 GOLD: $5,250                │
│                                 │
├─────────────────────────────────┤
│  TODAY'S QUESTS (3 pending)     │
│                                 │
│  ┌──────────────────────────┐  │
│  │ 🏋️ Complete 30-min Run   │  │
│  │ [UNCOMMON] ⭐⭐           │  │
│  │ +150 XP • 🔴 BODY +15   │  │
│  │ Time left: 6 hours       │  │
│  │ [ACTIVATE] [DETAILS]     │  │
│  └──────────────────────────┘  │
│                                 │
│  ┌──────────────────────────┐  │
│  │ 🧠 Meditate 10 minutes   │  │
│  │ [COMMON] ⭐                │  │
│  │ +50 XP • 🧠 MIND +5     │  │
│  │ [ACTIVATE] [DETAILS]     │  │
│  └──────────────────────────┘  │
│                                 │
├─────────────────────────────────┤
│  [🗺️ ZONES] [📜 QUESTS]        │
│  [👤 PROFILE] [🏆 ACHIEVEMENTS] │
└─────────────────────────────────┘
```

### Component Details
- **Character Card**: Gradient background, rounded corners, shadow
- **Stat Bars**: Color-coded, animated on load
- **Quest Cards**: Rarity color on left border, clear CTA buttons
- **Navigation**: Bottom tab bar or side menu

### Interactions
- Swipe on character card to view details
- Tap quest card to expand details
- Swipe through daily quests

---

## 2. QUEST LOG SCREEN

### Layout Structure
```
┌─────────────────────────────────┐
│  📜 QUEST LOG                   │
│  [Daily] [Weekly] [Boss] [Habit]│
├─────────────────────────────────┤
│                                 │
│  ACTIVE QUESTS (2)              │
│                                 │
│  ┌──────────────────────────┐  │
│  │ [EPIC] Finish Q1 Project │  │
│  │                          │  │
│  │ Progress: ████░░ 40%    │  │
│  │                          │  │
│  │ Rewards:                │  │
│  │ +500 XP  💰 +$500       │  │
│  │ 💪 BODY +25 ⚡ +15 DISC│  │
│  │                          │  │
│  │ Due in: 5 days          │  │
│  │ [UPDATE PROGRESS] [DETAILS] │  │
│  └──────────────────────────┘  │
│                                 │
│  AVAILABLE QUESTS (12)          │
│                                 │
│  🏋️ BODY REALM (8 quests)      │
│  ┌──────────────────────────┐  │
│  │ ⚪ Drink 8 Glasses       │  │
│  │ ⭐ [COMMON]             │  │
│  │ +10 XP • 1 min          │  │
│  └──────────────────────────┘  │
│  ┌──────────────────────────┐  │
│  │ 🟢 30-min Workout       │  │
│  │ ⭐⭐ [UNCOMMON]          │  │
│  │ +150 XP • 30 min        │  │
│  └──────────────────────────┘  │
│                                 │
│  🧠 MIND REALM (4 quests)      │
│  [Show more...] [Create Custom] │
│                                 │
└─────────────────────────────────┘
```

### Features
- **Tab Navigation**: Filter by quest type
- **Progress Display**: Visual bars for active quests
- **Quick Actions**: Accept/Update/Complete buttons
- **Custom Quest Creation**: Add personal goals
- **Search & Filter**: Find quests by difficulty or stat

---

## 3. CHARACTER PROFILE SCREEN

### Layout Structure
```
┌─────────────────────────────────┐
│  👤 CHARACTER PROFILE           │
├─────────────────────────────────┤
│                                 │
│  ╔═══════════════════════════╗  │
│  ║  [Large Avatar]           ║  │
│  ║  "The Consistent"         ║  │
│  ║  🏅 Legendary Adventurer  ║  │
│  ║                           ║  │
│  ║  Level: 12                ║  │
│  ║  Exp: 3,450/4,023         ║  │
│  ║  ████░ (86%)              ║  │
│  ╚═══════════════════════════╝  │
│                                 │
│  [CUSTOMIZE] [PERKS] [TITLES]   │
│                                 │
├─────────────────────────────────┤
│  CORE STATS                     │
│                                 │
│  🔴 BODY       45 (████░)      │
│  🧠 MIND       38 (███░░)      │
│  💰 WEALTH     42 (████░)      │
│  👥 SOCIAL     31 (███░░)      │
│  ⚡ DISCIPLINE 52 (█████░)      │
│                                 │
│  SOUL POINTS: 3 ✨             │
│                                 │
├─────────────────────────────────┤
│  ACHIEVEMENTS                   │
│                                 │
│  🌱 Novice (Lv5) ✓             │
│  ⚔️ Adventurer (Lv10) ✓         │
│  🏆 Champion (Lv25) 🔒         │
│  👑 Hero (Lv50) 🔒              │
│                                 │
│  🔥 3-Day Streak ✓             │
│  ⚡ Unstoppable (7-day) 🔒     │
│                                 │
│  [VIEW ALL ACHIEVEMENTS]        │
│                                 │
├─────────────────────────────────┤
│  LIFETIME STATS                 │
│                                 │
│  Total XP Earned:    15,234    │
│  Quests Completed:   156       │
│  Current Streak:     7 days    │
│  Longest Streak:     23 days   │
│  Total Gold Earned:  $12,450   │
│                                 │
│  [RESET] [EXPORT DATA]          │
└─────────────────────────────────┘
```

### Sections
1. **Header**: Large avatar with level and title
2. **Core Stats**: Full breakdown with bars
3. **Achievements**: Grid of unlocked/locked badges
4. **Lifetime Stats**: Career statistics

---

## 4. ZONE MAP SCREEN

### Layout Structure
```
┌─────────────────────────────────┐
│  🗺️ LIFE ZONES - WORLDS        │
│  "Choose your next adventure"   │
├─────────────────────────────────┤
│                                 │
│  ┌──────────┐    ┌──────────┐  │
│  │ 🏋️ BODY  │    │ 🧠 MIND  │  │
│  │ REALM    │    │ CITADEL  │  │
│  │          │    │          │  │
│  │Level 8   │    │Level 6   │  │
│  │████░░░░░ │    │██░░░░░░░ │  │
│  │          │    │          │  │
│  │25 Quests │    │18 Quests │  │
│  │[EXPLORE] │    │[EXPLORE] │  │
│  └──────────┘    └──────────┘  │
│                                 │
│  ┌──────────┐    ┌──────────┐  │
│  │ 💰 WEALTH│    │👥 SOCIAL │  │
│  │ GUILD    │    │ NEXUS    │  │
│  │          │    │          │  │
│  │Level 7   │    │Level 5   │  │
│  │███░░░░░░ │    │██░░░░░░░ │  │
│  │          │    │          │  │
│  │21 Quests │    │19 Quests │  │
│  │[EXPLORE] │    │[EXPLORE] │  │
│  └──────────┘    └──────────┘  │
│                                 │
│  ┌────────────────────────────┐ │
│  │ ⚡ DISCIPLINE NEXUS        │ │
│  │ "Master Consistency"       │ │
│  │                            │ │
│  │ Level: 12 (Average)        │ │
│  │ █████░░░░ (Mastery 50%)    │ │
│  │                            │ │
│  │ Perks: Momentum (7-day)    │ │
│  │ Streaks: All Zones Ready   │ │
│  │ [ENTER THE NEXUS]          │ │
│  └────────────────────────────┘ │
│                                 │
│  [LEADERBOARD] [STATS]          │
└─────────────────────────────────┘
```

### Interactions
- Tap zone card to view zone-specific quests
- See zone level (based on stat points)
- View zone-specific boss mission status
- Access zone leaderboards

---

## 5. QUEST COMPLETION SCREEN

### Layout Structure (Celebration Screen)
```
┌─────────────────────────────────┐
│                                 │
│      ✨ QUEST COMPLETE! ✨      │
│                                 │
│   [EPIC] Finish Q1 Project      │
│   "Deliver presentation to team"│
│                                 │
│           🎉 🎊 🎉              │
│                                 │
│   REWARDS EARNED:               │
│                                 │
│   ✨ +500 XP                   │
│   💰 +$250 Gold                │
│   💪 BODY +25 pts              │
│   ⚡ DISCIPLINE +15 pts         │
│                                 │
│   STREAK BONUS:                │
│   🔥 7-Day Consistency x2      │
│   ✨ +100 XP BONUS             │
│                                 │
│   ⭐ LOOT DROP ⭐              │
│   "Golden Achievement Badge"    │
│   (Rare Cosmetic)               │
│                                 │
│   [LEVEL UP TO 13!] 📈          │
│                                 │
│   [CONTINUE] [VIEW REWARDS]     │
│                                 │
└─────────────────────────────────┘
```

### Animation Sequence
1. Fade in with celebration emojis
2. XP numbers float up with +X animations
3. Stat numbers glow and increase
4. Gold counter animates with coins
5. Loot card appears with flip animation
6. Level up button appears (if applicable)

---

## 6. LEADERBOARD SCREEN

### Layout Structure
```
┌─────────────────────────────────┐
│  🏆 ZONE LEADERBOARD            │
│  [The Body Realm]               │
│  [All Time] [This Month] [Today]│
├─────────────────────────────────┤
│                                 │
│  1. 🥇 [You] Level 12          │
│     Streak: 7 days              │
│     XP Earned This Month: 4,230 │
│     ✨ Best Overall             │
│                                 │
│  2. 🥈 Alex Level 11            │
│     Streak: 12 days ⭐          │
│     XP Earned This Month: 3,890 │
│                                 │
│  3. 🥉 Jamie Level 10           │
│     Streak: 3 days              │
│     XP Earned This Month: 2,450 │
│                                 │
│  4. Sam Level 9                │
│     Streak: 2 days              │
│     XP Earned This Month: 1,980 │
│                                 │
│  5. Riley Level 8               │
│     Streak: 1 day               │
│     XP Earned This Month: 890   │
│                                 │
│  [INVITE FRIENDS] [STATS]       │
│                                 │
└─────────────────────────────────┘
```

---

## 🎨 Design System

### Typography Hierarchy

```
Headline (Level): 32sp, Bold, Amber
├── Title (Screen Header): 24sp, Bold, White
├── Subtitle (Zone/Quest Name): 18sp, SemiBold, White
├── Body (Description): 14sp, Regular, White/80%
└── Label (Stats/Numbers): 12sp, Medium, Color-coded
```

### Color System

**Primary Colors**
- Gold/Amber: `#FBBF24` - XP, rewards, highlights
- Purple Dark: `#1F2937` - Primary background
- Purple Darker: `#111827` - Secondary background

**Stat Colors**
- Body Red: `#EF4444`
- Mind Blue: `#3B82F6`
- Wealth Gold: `#FBBF24`
- Social Cyan: `#06B6D4`
- Discipline Purple: `#A855F7`

**Semantic Colors**
- Success Green: `#22C55E`
- Warning Orange: `#F97316`
- Error Red: `#DC2626`
- Neutral Gray: `#6B7280`

### Spacing Scale
- **xs**: 4px
- **sm**: 8px
- **md**: 16px
- **lg**: 24px
- **xl**: 32px
- **2xl**: 48px

### Border Radius
- **small**: 4px (inputs, badges)
- **medium**: 8px (cards, bars)
- **large**: 12px (large cards)
- **circular**: 50% (avatars)

---

## 🎬 Animation Guidelines

### Micro-interactions
- **Button Press**: Scale 0.98x → 1.0x (100ms)
- **Bar Fill**: Linear from 0% → target (800ms)
- **Stat Increase**: Scale + glow (600ms)
- **Card Reveal**: Slide up + fade (300ms)
- **Notification Pop**: Scale elastic (600ms)

### Page Transitions
- **Fade In**: 300ms
- **Slide (Up/Down)**: 400ms cubic-bezier
- **Shared Element**: 400ms with synchronized animation

### Feedback Animations
- **XP Gain**: Floating number + scale up (1s)
- **Level Up**: Shake effect + confetti (1.5s)
- **Achievement Unlock**: Scale + rotate (800ms)
- **Streak Update**: Bounce effect on fire emoji (600ms)

---

## 📱 Responsive Design

### Breakpoints
- **Mobile**: < 600px (default design)
- **Tablet**: 600px - 1200px (2-column layout)
- **Desktop**: > 1200px (3-column layout, side panels)

### Mobile-First Approach
- Design for 375px width first
- Expand padding/spacing for larger screens
- Stack components vertically on mobile

---

## ♿ Accessibility

### WCAG 2.1 AA Compliance
- **Color Contrast**: All text AAA compliant (7:1 minimum)
- **Touch Targets**: Minimum 48x48dp
- **Focus Indicators**: Visible keyboard navigation
- **Alt Text**: All icons have tooltips/semantic labels
- **Motion**: Respect `prefers-reduced-motion`

### Semantic HTML
- Proper heading hierarchy (H1 → H6)
- ARIA labels for icon buttons
- Form labels and error messages
- Screen reader tested

---

## 🔊 Sound Design

### Audio Feedback
- **Quest Accept**: Soft "whoosh" sound
- **XP Gain**: Coin-like "ding" (higher pitch = more XP)
- **Level Up**: Triumphant fanfare (1-2 seconds)
- **Achievement Unlock**: Celebratory chime
- **Streak Update**: Bonfire crackling sound
- **Quest Complete**: Satisfying "complete" sound

---

## 📐 Component Specifications

### XP Bar Component
```
Height: 16dp
Border Radius: 8dp
Background: rgba(255,255,255,0.1)
Progress: Amber-400
Animation: 800ms ease-in-out
```

### Stat Bar Component
```
Height: 12dp
Border Radius: 4dp
Width: Full (respects padding)
Color: Stat-specific
Label: Emoji + Stat Name
Value: Animated counter
```

### Level Display Component
```
Width: Variable (min 120dp)
Padding: 16dp all
Border Radius: 12dp
Gradient: Amber-700 → Amber-400
Shadow: Amber with 4dp blur
```

### Quest Card Component
```
Padding: 16dp
Border Radius: 8dp
Border Left: 4dp (rarity color)
Background: rgba(255,255,255,0.05)
Shadow: 2dp (subtle)
```

---

## 🎮 Interaction Patterns

### Pull-to-Refresh
- Gesture down on main screens
- Triggers data sync
- Shows loading spinner
- Haptic feedback on completion

### Swipe Gestures
- Left/Right: Navigate between tabs/sections
- Up: Dismiss modals
- Down: Pull-to-refresh

### Long Press
- Quest card: Show options (Delete, Duplicate, Pin)
- Stat bar: Show stat details and history

### Drag & Drop
- Reorder quests in quest log
- Add quests to favorites

---

This specification should guide the implementation of all UI components to maintain consistency, polish, and a cohesive game-like experience throughout the application.
