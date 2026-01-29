# Repeated Quests - Quick Reference

## 🎯 What It Does

Create a quest once with a repeat schedule → System auto-generates it on those days forever

## 📋 How to Use

```
1. Create Quest
2. Check "Repeat Every Week"
3. Select Days: Mon, Wed, Fri (for example)
4. Click Create
5. Done! Quest appears on those days automatically
```

## ✨ Examples

### Gym Routine
- **Title:** Gym Workout
- **Days:** Mon, Wed, Fri
- **XP:** 150
- Result: Shows up 3x per week automatically

### Daily Learning
- **Title:** Learn Flutter
- **Days:** Mon-Fri (select all 5)
- **XP:** 100
- Result: Shows up every weekday

### Weekend Fun
- **Title:** Social Hangout
- **Days:** Sat, Sun
- **XP:** 80
- Result: Shows up on weekends

## 🔧 How It Works

```
Template Created
     ↓
Every Day (on app start)
     ↓
Check: Is today a scheduled day?
     ├─ YES → Generate daily instance → Appears in list
     └─ NO → Wait for next scheduled day
     ↓
User Completes Quest
     ↓
Next Scheduled Day
     ↓
New Instance Generated → Appears Again
```

## 📊 Key Points

| Item | Details |
|------|---------|
| **Template** | What you create once with repeat settings |
| **Daily Instance** | What appears in quest list each scheduled day |
| **List Location** | Shows in regular quest list, no separation |
| **Appearance** | Looks like normal quests (user doesn't see difference) |
| **Rewards** | Full XP, gold, stat bonuses apply |
| **Frequency** | Repeats forever until deleted |
| **Deduplication** | Won't create twice on same day |

## ✅ Workflow

```
Monday Create "Gym" (Mon/Wed/Fri)
  ↓
Today (Mon) → "Gym" appears → Complete → Get rewards
  ↓
Tuesday → Nothing (not scheduled)
  ↓
Wednesday → "Gym" appears again → Complete → Get rewards
  ↓
Friday → "Gym" appears again → Complete → Get rewards
  ↓
Next Monday → "Gym" appears again (cycle repeats)
```

## 🎨 UI Checklist

When creating a quest, you'll see:

```
☐ Title
☐ Description
☐ Zone (Body, Mind, etc.)
☐ Rarity
☐ Base XP
☐ Base Gold
☐ [NEW] ✓ Repeat Every Week (checkbox)
☐ [NEW] Select Days (appears when checked)
  - Individual day chips (Mon, Tue, Wed, etc.)
  - Tap to toggle selection
  - Selected = highlighted in amber
```

## 🚀 Quick Start

1. **Open Quest Screen**
2. **Fill Details:**
   - Title: "Gym"
   - Zone: Body
   - XP: 150
   - Gold: 30
3. **Check "Repeat Every Week"**
4. **Tap Days:** Mon, Wed, Fri
5. **Create Quest**
6. **See it appear in quest list immediately!**

## ❓ Common Questions

**Q: How often do quests generate?**
A: Every time you open the app, and immediately when you create the template (if today matches).

**Q: What if I don't open the app on a scheduled day?**
A: It still generates when you do open the app next.

**Q: Can I have the same quest multiple times?**
A: No, system prevents duplicates on the same day.

**Q: Where are my templates stored?**
A: In the regular quest list, mixed with other quests.

**Q: Can I edit the days after creation?**
A: Create a new one with updated days. Delete old one if needed.

**Q: What if I want to stop it repeating?**
A: Delete it from the quest list.

**Q: Do different days create different quests?**
A: Each day creates a fresh instance. They're separate quests but from same template.

**Q: Are daily instances the same as the template?**
A: No. Template has `isRepeating=true` and `repeatedDays=[0,2,4]`. Daily instances have `isRepeating=false` and empty days.

## 💡 Best For

- ✅ Gym workouts (specific days)
- ✅ Daily habits (run, meditate)
- ✅ Learning schedules (Mon-Fri)
- ✅ Weekly social events (weekends)
- ✅ Side projects (specific days)
- ✅ Any routine activity

## ❌ Not Great For

- ✗ One-time quests
- ✗ Variable schedules
- ✗ Emergency tasks
- ✗ Ad-hoc activities

---

**Reminder:** Repeated quests are just templates that generate daily instances. User sees them as normal quests in the same list. No special treatment, full rewards apply! 🎯
