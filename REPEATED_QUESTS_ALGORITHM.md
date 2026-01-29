# Repeated Quests - Generation Algorithm

## 🎯 Overview

The repeated quest system now uses a smart algorithm that:
- ✅ Generates quests **once per day only** (prevents duplicates)
- ✅ Keeps **max 2 days ahead** (today + tomorrow)
- ✅ Automatically **cleans up old quests** (past due dates)
- ✅ Runs **efficiently** (checks generation date before processing)

## 🔄 How It Works

### Daily Generation Algorithm

```
App Starts
    ↓
Load lastGenerationDate from storage
    ↓
Check: Is today same day as lastGenerationDate?
    ├─ YES → Skip generation (already done today)
    └─ NO → Continue...
    ↓
Set lastGenerationDate = today
    ↓
For each day (today, tomorrow):
    ├─ Get all repeated quest templates
    ├─ Check if scheduled for this day
    ├─ Create daily instance if not exists
    └─ Add to quest list
    ↓
Clean up old quests (past due date)
    ↓
Save all to storage
```

### Key Features:

1. **Once Per Day Check**
   - Tracks `lastGenerationDate`
   - Compares: year, month, day
   - Skips if already generated today

2. **Max 2 Days Ahead**
   - Generate for: today (offset 0) + tomorrow (offset 1)
   - Never generate beyond tomorrow
   - Keeps quest list clean and focused

3. **Deduplication**
   - Checks: title + date + isDaily
   - Won't create same quest twice on same day
   - Multiple templates with same title work fine

4. **Automatic Cleanup**
   - Removes old daily instances
   - Checks: isDaily + dueDate < today
   - Prevents quest list from growing indefinitely

## 📋 Example Timeline

### Setup (Friday)
```
Create Repeated Quest "Gym"
├─ Days: Mon, Wed, Fri
└─ Store as template (isRepeating=true, repeatedDays=[0,2,4])
```

### Friday Morning (App Opens)
```
1. Load lastGenerationDate → null (first time)
2. Set lastGenerationDate = Friday
3. Generate for today (Friday):
   ├─ Friday is day 4 (Friday)
   ├─ "Gym" scheduled for Fri? YES
   └─ Create: "Gym" instance for Friday
4. Generate for tomorrow (Saturday):
   ├─ Saturday is day 5
   ├─ "Gym" scheduled for Sat? NO
   └─ Skip
5. Cleanup old quests → None to clean
6. Save to storage
   └─ lastGenerationDate = Friday
   └─ Quest list has: [Gym template, Gym Friday instance]
```

### Friday Evening (App Opens Again)
```
1. Load lastGenerationDate → Friday
2. Check: Today (Friday) == lastGenerationDate (Friday)? YES
3. Skip generation (return 0)
4. No changes to quest list
```

### Saturday Morning (Next Day - App Opens)
```
1. Load lastGenerationDate → Friday
2. Check: Today (Saturday) == lastGenerationDate (Friday)? NO
3. Set lastGenerationDate = Saturday
4. Generate for today (Saturday):
   ├─ Saturday is day 5
   ├─ "Gym" scheduled for Sat? NO
   └─ Skip
5. Generate for tomorrow (Sunday):
   ├─ Sunday is day 6
   ├─ "Gym" scheduled for Sun? NO
   └─ Skip
6. Cleanup old quests:
   ├─ "Gym Friday" instance has dueDate = Saturday
   ├─ Saturday < Saturday? NO (not < today)
   └─ Keep it (user might still complete it)
7. No new quests created
```

### Monday Morning (3 Days Later - App Opens)
```
1. Load lastGenerationDate → Saturday
2. Check: Today (Monday) == lastGenerationDate (Saturday)? NO
3. Set lastGenerationDate = Monday
4. Generate for today (Monday):
   ├─ Monday is day 0
   ├─ "Gym" scheduled for Mon? YES
   └─ Create: "Gym" instance for Monday
5. Generate for tomorrow (Tuesday):
   ├─ Tuesday is day 1
   ├─ "Gym" scheduled for Tue? NO
   └─ Skip
6. Cleanup old quests:
   ├─ "Gym Friday" instance (dueDate = Sat)
   ├─ Saturday < Monday? YES
   └─ Remove old instance
   ├─ "Gym Saturday" instance? (dueDate = Sun)
   ├─ Sunday < Monday? YES
   └─ Remove old instance (if it was created)
7. Save to storage
   └─ Quest list now has: [Gym template, Gym Monday instance]
```

## 🔧 Data Structures

### Template Quest (isRepeating=true)
```dart
Quest {
  id: "gym_001"
  title: "Gym Workout"
  isRepeating: true
  repeatedDays: [0, 2, 4]  // Mon, Wed, Fri
  isDaily: false           // Template itself
  createdDate: [whenever user created it]
  // ... other properties
}
```

### Daily Instance (isRepeating=false)
```dart
Quest {
  id: "gym_001_2026-01-27T08:00:00.000Z"
  title: "Gym Workout"        // Same as template
  isRepeating: false          // Individual instance
  repeatedDays: []            // Empty for instances
  isDaily: true               // Marked as daily instance
  createdDate: 2026-01-27     // Specific date
  dueDate: 2026-01-28         // Due next day
  // ... other properties copied from template
}
```

## 📊 Algorithm Flowchart

```
┌─────────────────────────┐
│   App Initialization    │
└────────────┬────────────┘
             ↓
┌─────────────────────────────────────┐
│ Load lastGenerationDate from storage │
└────────────┬────────────────────────┘
             ↓
┌────────────────────────────────────────────┐
│ Compare: today == lastGenerationDate (YMD)?│
└─────────┬──────────────────────┬───────────┘
          │YES                   │NO
          ↓                      ↓
    ┌──────────────┐   ┌─────────────────────┐
    │ Return 0     │   │ Set lastGenDate=now │
    │ Skip gen     │   └──────────┬──────────┘
    └──────────────┘              ↓
                        ┌─────────────────────┐
                        │ For each day (0, 1) │
                        │ offset from today   │
                        └──────────┬──────────┘
                                   ↓
                        ┌─────────────────────────┐
                        │ Get target date & DOW   │
                        └──────────┬──────────────┘
                                   ↓
                        ┌──────────────────────────────┐
                        │ Find all repeating templates │
                        │ with DOW match               │
                        └──────────┬───────────────────┘
                                   ↓
                        ┌────────────────────────────┐
                        │ For each matching template │
                        └──────────┬─────────────────┘
                                   ↓
                        ┌────────────────────────────┐
                        │ Check if instance exists   │
                        │ for this specific day      │
                        └──────────┬────────────────┬┘
                                   │YES          │NO
                        ┌──────────┴─┐      ┌─────┴──────────┐
                        │ Skip        │      │ Create instance│
                        │ (dedup)     │      └────────┬───────┘
                        └─────────────┘               ↓
                                           ┌──────────────────┐
                                           │ Add to allQuests │
                                           └────────┬─────────┘
                                                    ↓
                        ┌───────────────────────────────────────┐
                        │ All days & templates processed        │
                        └──────────┬────────────────────────────┘
                                   ↓
                        ┌──────────────────────────────┐
                        │ Cleanup old quest instances  │
                        │ (isDaily && dueDate < today) │
                        └──────────┬───────────────────┘
                                   ↓
                        ┌──────────────────────────────┐
                        │ Save all quests to storage   │
                        │ Save lastGenerationDate      │
                        └──────────┬───────────────────┘
                                   ↓
                        ┌──────────────────────────────┐
                        │ Return questsCreated count   │
                        └──────────────────────────────┘
```

## ✨ Benefits

1. **Efficiency**
   - Only one generation per day
   - Prevents redundant processing
   - Minimal CPU/battery usage

2. **Clean Quest List**
   - Max 2 days of quests at any time
   - Old quests automatically removed
   - No clutter from future quests

3. **Reliability**
   - Deduplication prevents duplicates
   - Persistent generation date
   - Survives app restarts and crashes

4. **User Experience**
   - Quest list always focused on near-term
   - No overwhelming number of tasks
   - Clear "today" and "tomorrow" distinction

## 🔍 Edge Cases Handled

### Case 1: User doesn't open app for 3 days
```
Mon: lastGenerationDate = Monday, generate Mon+Tue
    ↓
Wed: lastGenerationDate = Wednesday
     - Old instances (Mon, Tue) cleaned up
     - New instances (Wed, Thu) created
     - No duplicates because dates are different
```

### Case 2: Multiple templates for same day
```
"Gym" (Mon, Wed, Fri)
"Run" (Mon, Wed, Fri)

Monday:
├─ Create "Gym" instance for Monday
├─ Create "Run" instance for Monday
└─ Both appear in quest list (no conflict)
```

### Case 3: App crashes and restarts same day
```
Morning:
├─ lastGenerationDate = Monday
├─ Generate quests
└─ Save lastGenerationDate

App crashes
    ↓
Restart same day:
├─ Load lastGenerationDate = Monday
├─ Check: Today == Monday? YES
├─ Skip generation
└─ Use previously generated quests
```

## 📱 Storage Details

### Stored in Character Box:
```dart
_characterBox.put('last_generation_date', '2026-01-29T08:30:00.000Z')
```

### Loaded on App Start:
```dart
final lastGenDate = storageService.loadLastGenerationDate();
gameService.setLastGenerationDate(lastGenDate);
```

### Updated After Generation:
```dart
if (questsCreated > 0) {
  await storageService.saveLastGenerationDate(DateTime.now());
  await storageService.saveQuests(gameService.allQuests);
}
```

## 🎯 Summary

**The algorithm ensures:**
- ✅ Quests generate **once per day** (tracked by lastGenerationDate)
- ✅ Max **2 days ahead** (today + tomorrow, no more)
- ✅ **Old quests removed** automatically (cleanup)
- ✅ **No duplicates** (deduplication checks)
- ✅ **Persistent** across app restarts
- ✅ **Efficient** (skips generation if already done)

This keeps the quest list clean, focused, and prevents the list from becoming messy with too many future quests! 🚀
