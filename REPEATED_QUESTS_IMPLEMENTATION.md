# Repeated Quests - Implementation Summary

## 🎯 What Was Built

A feature that lets users create quests once with a repeat schedule (Mon/Wed/Fri, Daily, etc.), and the system automatically generates them on those days without manual creation.

## 🔧 Technical Changes

### 1. Quest Model (`lib/models/quest.dart`)

**Added Field:**
```dart
List<int> repeatedDays; // 0=Monday, 1=Tuesday, ..., 6=Sunday
```

**Updated:**
- Constructor to accept `repeatedDays`
- `toJson()` to serialize the field
- `fromJson()` to deserialize the field

### 2. Quest Screen UI (`lib/screens/quest_screen.dart`)

**Added UI Components:**

```dart
// New state variables
bool _isRepeated = false;
List<int> _selectedDays = [];
final List<String> _dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
```

**Added to form:**
```dart
// Checkbox to enable repeat
CheckboxListTile(
  value: _isRepeated,
  onChanged: (value) { ... },
  title: const Text('Repeat Every Week'),
)

// Day selection chips (shows only if _isRepeated == true)
Wrap(
  spacing: 8,
  children: List.generate(7, (index) => FilterChip(...))
)
```

**Updated quest creation:**
```dart
isRepeating: _isRepeated,
repeatedDays: _selectedDays,
```

### 3. Game Service (`lib/services/game_service.dart`)

**Added Method:**
```dart
int generateRepeatedQuestsForToday() {
  // 1. Get today's weekday (0-6)
  // 2. Find all quests with isRepeating=true and today in repeatedDays
  // 3. For each, create a daily instance
  // 4. Check for duplicates (same title + same day)
  // 5. Return count of created quests
}
```

**Logic:**
- Looks at today's weekday
- Finds all repeated quest templates with that day
- Creates fresh daily instances from templates
- Prevents duplicates on same day

### 4. App Initialization (`lib/main.dart`)

**Added:**
```dart
// Generate repeated quests for today on app start
gameService.generateRepeatedQuestsForToday();
storageService.saveQuests(gameService.allQuests);
```

### 5. Quest Creation Enhancement (`lib/screens/quest_screen.dart`)

**Added automatic generation:**
```dart
// If this is a repeated quest and today is a scheduled day, generate it now
if (_isRepeated && _selectedDays.isNotEmpty) {
  final now = DateTime.now();
  final todayWeekday = now.weekday - 1;
  
  if (_selectedDays.contains(todayWeekday)) {
    gameService.generateRepeatedQuestsForToday();
  }
}
```

## 📊 How It Works

### User Flow:

```
User Creates Quest
├─ Title: "Gym"
├─ Check: "Repeat Every Week" ✓
├─ Select Days: Mon, Wed, Fri
└─ Click "Create Quest"
    ↓
Two Things Happen:
├─ Template Saved (with repeatedDays=[0,2,4])
└─ If Today is Mon/Wed/Fri:
    └─ Daily Instance Created Immediately
        └─ Appears in Quest List
```

### Daily Generation:

```
App Start (Every Day)
├─ Load all quests from storage
├─ Call generateRepeatedQuestsForToday()
│  ├─ Get today's weekday (e.g., 2 = Wednesday)
│  ├─ Find templates where repeatedDays contains 2
│  ├─ Create daily instances for each match
│  └─ Check for duplicates (same title + same date)
└─ Save to storage
```

### Quest Completion:

```
User Completes Daily Instance
├─ Rewards applied (+XP, +Gold, +Stat)
├─ Quest marked completed
├─ Quest disappears from list
└─ Next scheduled day:
    └─ New instance generated
```

## 📁 File Changes Summary

| File | Changes |
|------|---------|
| `lib/models/quest.dart` | Added `repeatedDays` field + serialization |
| `lib/screens/quest_screen.dart` | Added repeat checkbox + day selector UI |
| `lib/services/game_service.dart` | Added `generateRepeatedQuestsForToday()` method |
| `lib/main.dart` | Added daily generation on app startup |

## ✨ Key Features

| Feature | How It Works |
|---------|-------------|
| **No Separation** | Daily instances are regular Quest objects in `allQuests` |
| **Single List** | User sees all quests together (manual + repeated) |
| **Auto-Generation** | Runs on app start + on quest creation if needed |
| **Deduplication** | Checks title + repeat days + creation date |
| **Persistence** | Both templates and instances saved to storage |
| **Full Rewards** | Daily instances get full XP, gold, stat bonuses |
| **Simple UI** | Just a checkbox + day chips |

## 🎨 UI Flow

```
Quest Screen
├─ [Create New Quest] Form
│  ├─ Title field
│  ├─ Description field
│  ├─ Zone dropdown
│  ├─ Rarity dropdown
│  ├─ XP slider
│  ├─ Gold slider
│  ├─ [NEW] ✓ Repeat Every Week (checkbox)
│  └─ [NEW] Select Days: (shows only if checked)
│     ├─ [Mon] [Tue] [Wed] [Thu] [Fri] [Sat] [Sun]
│     └─ (FilterChips - tap to toggle)
│
└─ Active Quests List
   ├─ 🏋️ Gym Workout (daily instance)
   ├─ 🏃 Morning Run (daily instance)
   └─ 🧠 Learn Flutter (manual)
```

## 💾 Data Structure

### Template Quest (What user creates):
```json
{
  "id": "quest-123",
  "title": "Gym Workout",
  "isRepeating": true,
  "repeatedDays": [0, 2, 4],  // Mon, Wed, Fri
  "baseXP": 150,
  "baseGold": 30,
  "createdDate": "2026-01-29T..."
}
```

### Daily Instance (What appears on scheduled day):
```json
{
  "id": "quest-123_2026-01-29T08:00:00.000Z",
  "title": "Gym Workout",
  "isRepeating": false,     // Instance is not repeating
  "repeatedDays": [],       // Instance has no repeat schedule
  "baseXP": 150,
  "baseGold": 30,
  "createdDate": "2026-01-29T08:00:00.000Z",
  "dueDate": "2026-01-30T08:00:00.000Z"
}
```

## ✅ What Works

- ✅ Create repeated quest with day selection
- ✅ Select multiple days (Mon/Wed/Fri)
- ✅ Select all days (daily)
- ✅ Quest appears if created on a scheduled day
- ✅ Quest doesn't appear if created on non-scheduled day
- ✅ Daily instances generated on app start
- ✅ Immediate generation on quest creation (if today)
- ✅ Deduplication prevents same quest twice per day
- ✅ Full rewards apply to daily instances
- ✅ Persistence across app restarts
- ✅ UI shows/hides day selector based on repeat checkbox

## 🚀 Usage Example

```dart
// User creates this quest:
Quest(
  title: "Gym Workout",
  zone: "body",
  isRepeating: true,
  repeatedDays: [0, 2, 4],  // Mon, Wed, Fri
  baseXP: 150,
)

// On Monday:
// - System creates daily instance
// - User sees "Gym Workout" in quest list
// - Completes it, gets 150 XP + rewards
// - Quest disappears

// On Tuesday:
// - App checks schedules
// - No match for Tuesday
// - Nothing happens

// On Wednesday:
// - System creates new daily instance
// - "Gym Workout" appears again
// - User can complete again
```

## 🔄 Example Timelines

### Timeline 1: Create on Monday (Today is Monday)

```
Monday 9:00 AM
├─ User creates "Gym" (Mon/Wed/Fri)
├─ System generates daily instance immediately
└─ "Gym" appears in quest list

Monday 10:00 AM
├─ User completes "Gym"
└─ Quest disappears

Wednesday 8:00 AM
├─ App opens
├─ Checks: Is "Gym" scheduled for Wed? YES
├─ Generates new daily instance
└─ "Gym" appears again
```

### Timeline 2: Create on Tuesday (Today is Tuesday)

```
Tuesday 9:00 AM
├─ User creates "Gym" (Mon/Wed/Fri)
├─ Template saved
└─ No quest appears (Tuesday not scheduled)

Wednesday 8:00 AM
├─ App opens
├─ Checks: Is "Gym" scheduled for Wed? YES
├─ Generates daily instance
└─ "Gym" appears

Friday 8:00 AM
├─ App opens
├─ Checks: Is "Gym" scheduled for Fri? YES
├─ Generates daily instance
└─ "Gym" appears again
```

## 📚 Documentation

Created:
- `REPEATED_QUESTS_GUIDE.md` - User guide with examples
- `REPEATED_QUESTS_TESTING.md` - Testing procedures

## 🎯 Next Steps (Optional)

Potential enhancements:
1. Add visual indicator (badge) showing a quest is repeated
2. Add edit functionality for repeat schedules
3. Add "edit schedule" option in quest list
4. Show next occurrence date
5. Add templates (preset: Gym Mon/Wed/Fri, Run daily, etc.)
6. Add bulk operations (disable all, delete all)

## ✨ Result

Users can now:
- Create "Gym" quest once → it appears Mon/Wed/Fri automatically
- Create "Morning Run" → appears Daily without creating each day
- Never manually recreate the same quest again
- Reduce "quest creation fatigue"
- Focus on completing quests instead

Perfect for building consistent habits and routines! 🎯
