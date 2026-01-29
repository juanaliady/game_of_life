# Repeated Quests - Visual Guide

## 🎨 UI Layout

### Before (Original Quest Form)

```
┌─────────────────────────────────────┐
│ Create New Quest                    │
├─────────────────────────────────────┤
│ [Title field]                       │
│ [Description field]                 │
│ [Zone dropdown] [Rarity dropdown]   │
│ [XP slider]        [Gold slider]    │
│ [Create Quest Button]               │
└─────────────────────────────────────┘
```

### After (With Repeated Quest Feature)

```
┌─────────────────────────────────────┐
│ Create New Quest                    │
├─────────────────────────────────────┤
│ [Title field]                       │
│ [Description field]                 │
│ [Zone dropdown] [Rarity dropdown]   │
│ [XP slider]        [Gold slider]    │
│                                     │
│ ✓ Repeat Every Week                │ ← NEW
│                                     │
│ Select Days:                        │ ← NEW
│ [Mon][Tue][Wed][Thu][Fri]          │ ← NEW
│ [Sat][Sun]                          │ ← NEW
│                                     │
│ [Create Quest Button]               │
└─────────────────────────────────────┘
```

## 🔄 User Interaction Flow

### Scenario 1: Create Normal Quest

```
[Checkbox] Repeat Every Week
     ↓
   UNCHECKED
     ↓
Day Selector Hidden
     ↓
Quest created as normal (no repeat)
```

### Scenario 2: Create Repeated Quest

```
[Checkbox] Repeat Every Week
     ↓
   CHECK IT ✓
     ↓
Day Selector Appears
     ↓
User Selects Days
[Mon] ✓  [Tue]    [Wed] ✓  [Thu]
[Fri] ✓  [Sat]    [Sun]
     ↓
Click "Create Quest"
     ↓
Template Saved + Daily Instance Generated
     ↓
Quest Appears in List (if today matched)
```

## 📱 Quest List Display

### What User Sees in Quest List

```
┌──────────────────────────────────┐
│ Active Quests (6)                │
├──────────────────────────────────┤
│ 🏋️  Gym Workout                  │ ← Daily from repeated
│     150 XP | 30 Gold            │   Mon/Wed/Fri
│     [Complete Quest]             │
│                                  │
│ 🏃  Morning Run                   │ ← Daily from repeated
│     80 XP | 15 Gold             │   Mon-Fri
│     [Complete Quest]             │
│                                  │
│ 📚  Learn Flutter                │ ← Manual (one-time)
│     100 XP | 20 Gold            │
│     [Complete Quest]             │
│                                  │
│ 💪  Study Time                   │ ← Daily from repeated
│     60 XP | 12 Gold             │   Tue/Thu/Sat
│     [Complete Quest]             │
│                                  │
│ 🧘  Meditation                   │ ← Daily from repeated
│     50 XP | 10 Gold             │   Daily (Mon-Sun)
│     [Complete Quest]             │
│                                  │
│ 🎮  Gaming Session               │ ← Manual (one-time)
│     75 XP | 18 Gold             │
│     [Complete Quest]             │
└──────────────────────────────────┘
```

**User can't tell which are repeated vs manual!**

## 🎯 Day Selection UI

### Unselected State

```
Select Days:
┌─────────────────────────────────┐
│ Mon  Tue  Wed  Thu  Fri  Sat Sun │
└─────────────────────────────────┘
```

### Selected State (Mon/Wed/Fri)

```
Select Days:
┌─────────────────────────────────┐
│ Mon  Tue  Wed  Thu  Fri  Sat Sun │
│ ███  ░░░  ███  ░░░  ███  ░░░ ░░░ │
│ Selected = Amber background     │
└─────────────────────────────────┘
```

### Different Selections

**Gym Routine (Mon/Wed/Fri):**
```
[███] [░░░] [███] [░░░] [███] [░░░] [░░░]
```

**Daily (All Days):**
```
[███] [███] [███] [███] [███] [███] [███]
```

**Weekend Only:**
```
[░░░] [░░░] [░░░] [░░░] [░░░] [███] [███]
```

**Weekdays (Mon-Fri):**
```
[███] [███] [███] [███] [███] [░░░] [░░░]
```

## 🔄 System Generation Timeline

### Week View (Mon-Sun)

```
MONDAY
├─ App Opens
├─ Check: "Gym" scheduled? YES
├─ Check: "Run" scheduled? YES
├─ Check: "Meditation" scheduled? YES
└─ Generate 3 daily instances
   ↓
   Quest List Shows:
   ├─ Gym (instance #1)
   ├─ Run (instance #1)
   └─ Meditation (instance #1)

TUESDAY
├─ App Opens
├─ Check: "Gym" scheduled? NO
├─ Check: "Run" scheduled? YES
├─ Check: "Meditation" scheduled? YES
└─ Generate 2 daily instances
   ↓
   Quest List Shows:
   ├─ Run (instance #2)
   └─ Meditation (instance #2)

WEDNESDAY
├─ App Opens
├─ Check: "Gym" scheduled? YES
├─ Check: "Run" scheduled? YES
├─ Check: "Meditation" scheduled? YES
└─ Generate 3 daily instances
   ↓
   Quest List Shows:
   ├─ Gym (instance #2)
   ├─ Run (instance #3)
   └─ Meditation (instance #3)

... (continues pattern)
```

## 📊 Template vs Instance Lifecycle

```
TEMPLATE (What you create)
├─ ID: quest-123
├─ Title: "Gym Workout"
├─ isRepeating: TRUE
├─ repeatedDays: [0, 2, 4]
├─ Zone: Body
├─ BaseXP: 150
└─ Stored Forever (until deleted)

DAILY INSTANCE #1 (Monday)
├─ ID: quest-123_2026-01-27T...
├─ Title: "Gym Workout" (same)
├─ isRepeating: FALSE
├─ repeatedDays: []
├─ Zone: Body (same)
├─ BaseXP: 150 (same)
├─ CreatedDate: 2026-01-27
└─ Appears for 1 day, then disappears

DAILY INSTANCE #2 (Wednesday)
├─ ID: quest-123_2026-01-29T...
├─ Title: "Gym Workout" (same)
├─ isRepeating: FALSE
├─ repeatedDays: []
├─ Zone: Body (same)
├─ BaseXP: 150 (same)
├─ CreatedDate: 2026-01-29
└─ Appears for 1 day, then disappears

DAILY INSTANCE #3 (Friday)
├─ ID: quest-123_2026-01-31T...
├─ Title: "Gym Workout" (same)
├─ isRepeating: FALSE
├─ repeatedDays: []
├─ Zone: Body (same)
├─ BaseXP: 150 (same)
├─ CreatedDate: 2026-01-31
└─ Appears for 1 day, then disappears
```

## ✨ Example: Complete User Journey

### Step 1: Create Repeated Quest

```
TIME: Monday 8:00 AM

┌────────────────────────────┐
│ Create New Quest           │
├────────────────────────────┤
│ Title: Gym Workout         │
│ Zone: Body                 │
│ XP: 150, Gold: 30         │
│ ✓ Repeat Every Week        │
│                            │
│ Select Days:               │
│ [Mon] [Wed] [Fri]         │
│                            │
│ [Create Quest]             │
└────────────────────────────┘
         ↓ CLICK
    TEMPLATE SAVED
    INSTANCE CREATED (today is Mon)
```

### Step 2: Appears in List

```
TIME: Monday 8:01 AM

Active Quests (2)
├─ 🏋️ Gym Workout
│  150 XP | 30 Gold
│  [Complete Quest]
└─ 📚 Other Quest
   [Complete Quest]
```

### Step 3: Complete Quest

```
TIME: Monday 10:00 AM

User clicks [Complete Quest]
         ↓
┌──────────────────────────┐
│ ✨ Quest Completed!      │
├──────────────────────────┤
│ XP Earned: +150          │
│ Gold Earned: +30         │
│ 💪 Body: +15             │
│ [Awesome!]               │
└──────────────────────────┘
         ↓ CLOSE
    QUEST DISAPPEARS
```

### Step 4: Wednesday Auto-Generation

```
TIME: Wednesday 8:00 AM

App Opens
     ↓
Check Schedules
     ↓
"Gym Workout" scheduled for Wed? YES
     ↓
Generate Daily Instance
     ↓
Active Quests (2)
├─ 🏋️ Gym Workout
│  150 XP | 30 Gold
│  [Complete Quest]
└─ 📚 Other Quest
   [Complete Quest]

(User didn't need to create anything!)
```

## 🔧 System Architecture Diagram

```
┌──────────────────────────────┐
│   User Creates Quest         │
│   with Repeat Schedule       │
└──────────────┬───────────────┘
               ↓
       ┌───────────────┐
       │ SAVE TEMPLATE │
       │               │
       │ isRepeating:  │
       │   TRUE        │
       │ repeatedDays: │
       │   [0,2,4]     │
       └───────┬───────┘
               ↓
     ┌─────────────────────┐
     │   App Initialization│
     │   (every startup)   │
     └────────┬────────────┘
              ↓
    ┌──────────────────────┐
    │ generateRepeatQuests │
    │ ForToday()           │
    │                      │
    │ 1. Get today's DOW   │
    │ 2. Find templates    │
    │ 3. Check day match   │
    │ 4. Create instances  │
    │ 5. Check duplicates  │
    └────────┬─────────────┘
             ↓
    ┌─────────────────────┐
    │  Daily Instance #1  │
    │  (isRepeating:FALSE)│
    │  (repeatedDays:[])  │
    └────────┬────────────┘
             ↓
    ┌─────────────────────┐
    │  Display in Quest   │
    │  List (same as      │
    │  manual quests)     │
    └────────┬────────────┘
             ↓
    ┌─────────────────────┐
    │  User Completes     │
    │  → Rewards Apply    │
    │  → Quest Disappears │
    └────────┬────────────┘
             ↓
    (Next scheduled day)
             ↓
    Next Daily Instance
    Generated & Appears
```

## 📋 Comparison: Before vs After

### Before (Manual Approach)

```
Monday: "I need to go to gym"
        Create quest manually
        Add to quest list
        Complete quest
        Delete quest

Wednesday: "I need to go to gym again"
           Create quest manually AGAIN
           Add to quest list
           Complete quest
           Delete quest

Friday: "AGAIN!"
        Create quest manually AGAIN AGAIN
        ...
```

### After (Repeated Quest)

```
Monday: Create "Gym" once
        Select Mon/Wed/Fri
        Done!

Today-Forward: Quest appears automatically
               on Mon/Wed/Fri
               User just completes it
               System handles the rest
```

---

**Visual takeaway:** Users go from creating the same quest repeatedly to creating once and letting the system handle it! ✨
