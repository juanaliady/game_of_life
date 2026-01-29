# Repeated Quests Feature

## 🔄 What Are Repeated Quests?

Repeated quests automatically generate themselves on specific days of the week. Instead of manually creating the same quest every Monday, Wednesday, and Friday, you create it once with a repeat schedule.

## 📋 How to Create a Repeated Quest

### Step-by-Step:

1. **Go to Quest Screen**
   - Open the main Quests screen

2. **Fill in Quest Details**
   - **Title:** "Gym Workout"
   - **Description:** "Go to the gym and exercise"
   - **Stat Zone:** Body
   - **Rarity:** Common
   - **Base XP:** 100
   - **Base Gold:** 25

3. **Check "Repeat Every Week"**
   - A new checkbox appears with day selection

4. **Select Days**
   - Monday ✓
   - Wednesday ✓
   - Friday ✓

5. **Click "Create Quest"**
   - The repeated quest is created
   - If today is one of the selected days, a daily version appears immediately in your quest list

## ✨ How It Works

### The System:

```
You Create Repeated Quest
├─ Title: "Gym Workout"
├─ Days: Mon, Wed, Fri
└─ Rewards: 100 XP, 25 Gold
    ↓
Template Stored
    ↓
Every Day (on app start):
├─ Check today's day of week
├─ Look for repeated quests scheduled for today
├─ Create daily instances
    ↓
Daily Instance Appears in Quest List
├─ Looks like a normal quest
├─ Can be completed normally
├─ Rewards apply normally
    ↓
Next Occurrence:
└─ Same process repeats automatically
```

### Example Timeline:

```
Monday 8:00 AM
├─ App opens
├─ Checks: Is "Gym Workout" scheduled for Monday? YES
└─ Creates daily version → Appears in quest list

Monday 9:00 PM
├─ User completes "Gym Workout"
├─ Receives: 100 XP + 25 Gold + Body stat bonus
└─ Quest disappears

Tuesday 8:00 AM
├─ App opens
├─ Checks: Is "Gym Workout" scheduled for Tuesday? NO
└─ No quest created

Wednesday 8:00 AM
├─ App opens
├─ Checks: Is "Gym Workout" scheduled for Wednesday? YES
└─ Creates new daily version → Appears in quest list again
```

## 🎯 Key Points

| Feature | Details |
|---------|---------|
| **Template** | The repeated quest you create is stored as a template |
| **Daily Instances** | Each day a new quest is created from the template |
| **Single List** | Daily quests appear in the same quest list as manual quests |
| **No Difference** | User can't tell if a quest is repeated or manually created |
| **Full Rewards** | All XP, gold, and stat bonuses work normally |
| **Deduplication** | System prevents creating the same quest twice on the same day |

## 📝 Important Details

### When Quests Are Generated:
- **On App Start:** Every time you open the app, it checks and generates quests for that day
- **On Quest Creation:** If you create a repeated quest and today is a scheduled day, it generates immediately

### Template vs. Daily Instance:
- **Template (What you create):** Stored forever with the repeat schedule
- **Daily Instance (What appears):** Created daily, can be completed and disappears

```
Your Quests List Might Look Like:
┌─────────────────────────────────┐
│ Create New Quest [form...]      │
│ Active Quests (5)               │
├─────────────────────────────────┤
│ 🏋️  Gym Workout                 │ ← Daily instance (from template)
│     Complete Button             │
│                                 │
│ 🧠 Learn Flutter                │ ← Manual quest (one-time)
│     Complete Button             │
│                                 │
│ 💪 Morning Run                   │ ← Daily instance (from template)
│     Complete Button             │
└─────────────────────────────────┘
```

## 🎨 UI Walkthrough

### Creating a Repeated Quest:

```
1. Fill in quest details normally
2. See checkbox: [✓] Repeat Every Week
3. Days appear below:
   
   Select Days:
   [Mon] [Tue] [Wed] [Thu] [Fri] [Sat] [Sun]
   
4. Click the days you want (they turn amber)
5. Click "Create Quest"
6. Done!
```

### What Happens Next:

- If today is a selected day: Quest appears immediately in your list
- If today is not selected: Quest waits until the next scheduled day
- Every time you open the app on a scheduled day: Quest auto-appears

## ✅ Common Scenarios

### Scenario 1: Create Gym for Mon/Wed/Fri on a Tuesday
```
Tuesday 10:00 AM
├─ Create "Gym Workout" (Mon/Wed/Fri)
├─ Template stored
└─ No quest appears (today is Tuesday)

Wednesday 8:00 AM (next day)
├─ App opens
├─ Generates "Gym Workout" for Wednesday
└─ Quest appears in list
```

### Scenario 2: Create Morning Run on a Wednesday (and today is Wednesday)
```
Wednesday 6:00 AM
├─ Create "Morning Run" (Mon-Fri)
├─ Template stored
└─ Generates daily instance immediately
└─ Quest appears in quest list right away!
```

### Scenario 3: Multiple Overlapping Repeats
```
Your Templates:
├─ "Gym Workout" (Mon, Wed, Fri)
├─ "Morning Run" (Mon-Fri daily)
└─ "Meditation" (Sat, Sun)

Monday Morning (App Opens):
├─ Creates "Gym Workout" (Mon is scheduled)
├─ Creates "Morning Run" (Mon is scheduled)
└─ Both appear in quest list together!
```

## 🔧 Managing Repeated Quests

### To Edit a Repeated Quest:
- Edit the template directly in the quest creation form
- Create a new template with different days
- (Currently can't edit after creation - consider deleting and recreating)

### To Stop a Repeated Quest:
- Delete the template from your quests list
- No more daily instances will be created

### To Disable Temporarily:
- Create a new one with different days when needed
- Or delete and recreate with new schedule

## 💡 Best Practices

1. **Weekly Repeats:** Use for consistent routines (gym, learning, meditation)
2. **Daily Repeats:** Use for habits (morning run, journaling, review)
3. **Specific Goals:** Combine with different rewards to track progress
4. **Zone Alignment:** Match the quest to its primary stat zone

### Example Templates:

| Quest | Days | Zone | XP | Use Case |
|-------|------|------|-----|----------|
| Gym Workout | Mon, Wed, Fri | Body | 150 | Fitness routine |
| Learn Something | Daily (Mon-Fri) | Mind | 100 | Skill building |
| Social Hangout | Sat, Sun | Social | 80 | Weekly fun |
| Project Work | Daily | Wealth | 120 | Side project |
| Meditation | Daily | Discipline | 50 | Mental health |

## ❓ FAQ

**Q: Can I change the days after creating a quest?**
A: Create a new template with the new schedule. Delete the old one if not needed.

**Q: What if I complete a quest but don't open the app the next day?**
A: The app generates the quest when you next open it. No quests are missed.

**Q: Can I have the same quest multiple times a day?**
A: No, the system prevents duplicates on the same day.

**Q: Do daily instances count as separate quests?**
A: Yes, each daily instance is a separate quest in storage, but the user sees them as the same recurring task.

**Q: What happens to completed quests?**
A: They disappear from the list after completion. New instances generate the next scheduled day.

---

## 🚀 Summary

**Repeated Quests = Never manually create the same quest again!**

- Create once → Auto-appears on scheduled days
- Looks like normal quests → No confusion
- Full rewards → All XP/gold/stats apply
- Simple toggle → Just check the "Repeat" box
- Easy management → Create/delete templates

Perfect for building consistent habits and routines! 🎯
