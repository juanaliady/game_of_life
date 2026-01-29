# Testing Repeated Quests

## 🧪 Quick Test

### Test 1: Create a Repeated Quest for Today

1. **Open the app**
2. **Go to Quest Screen**
3. **Create Quest:**
   - Title: "Test Gym"
   - Description: "Testing repeated quests"
   - Zone: Body
   - Base XP: 100
   - Base Gold: 20

4. **Enable Repeat:**
   - Check ✓ "Repeat Every Week"
   - Select **TODAY'S DAY** (e.g., if it's Monday, check Mon)

5. **Create Quest**

**Expected Result:**
- ✅ "Test Gym" template is created
- ✅ A daily instance appears immediately in your quest list
- ✅ You can complete it like a normal quest
- ✅ Rewards are given (100 XP, 20 Gold, +Body stat)

---

### Test 2: Create a Repeated Quest for Tomorrow

1. **Create Quest:**
   - Title: "Test Run"
   - Check ✓ "Repeat Every Week"
   - Select **TOMORROW'S DAY** (e.g., if today is Monday, check Tue)

2. **Create Quest**

**Expected Result:**
- ✅ "Test Run" template is created
- ✅ **NO** quest appears in list (not today!)
- ✅ Template is saved
- ✅ Tomorrow (or next time that day comes), quest auto-appears

---

### Test 3: App Restart Persistence

1. **Complete Test 1** (if not done)
2. **Note:** "Test Gym" is in your quest list
3. **Close the app completely**
4. **Reopen the app**

**Expected Result:**
- ✅ "Test Gym" is still in the quest list
- ✅ If it's still the same day: template + daily instance both exist
- ✅ No duplicates created

---

### Test 4: Multiple Days Selected

1. **Create Quest:**
   - Title: "Workout"
   - Check ✓ "Repeat Every Week"
   - Select: **Mon, Wed, Fri**

2. **Create Quest**

**Expected Result:**
- ✅ Template created with those 3 days
- ✅ If today is Mon/Wed/Fri: quest appears immediately
- ✅ If today is Tue/Thu/Sat/Sun: no quest appears

---

### Test 5: Complete a Repeated Quest

1. **Have a repeated quest in your list**
2. **Click "Complete Quest"** on a repeated quest
3. **See the rewards dialog**

**Expected Result:**
- ✅ +XP, +Gold shown
- ✅ Stat bonuses shown
- ✅ Quest disappears from list
- ✅ Next scheduled day, it reappears

---

### Test 6: Multiple Repeated Quests Same Day

1. **Create:**
   - "Gym" (Mon, Wed, Fri)
   - "Run" (Daily / Mon-Fri)
   - Both with today's day selected

2. **Create both**

**Expected Result:**
- ✅ Both quests appear in list
- ✅ Both can be completed independently
- ✅ Both show correct rewards
- ✅ Both disappear after completion

---

## ✅ Verification Checklist

| Test | Expected | Status |
|------|----------|--------|
| Create repeated quest for today | Quest appears immediately | ⏳ |
| Create repeated quest for other day | No quest appears yet | ⏳ |
| Complete repeated quest | Get full rewards | ⏳ |
| Close & reopen app | Quests still there | ⏳ |
| Multiple repeats same day | All appear together | ⏳ |
| No duplicates on restart | Each quest appears once | ⏳ |
| All days selector works | Can select multiple days | ⏳ |
| Day checkbox UI appears | Shows when repeat checked | ⏳ |
| Switching repeat off/on | Days list appears/disappears | ⏳ |

---

## 🐛 Troubleshooting

### Problem: Repeated quest created but doesn't appear in list

**Check:**
- [ ] Is today one of the selected days?
  - If YES: Should appear - there's a bug
  - If NO: That's normal - it will appear on the scheduled day
  
- [ ] Check the template was created
  - Look in the quest list for the template itself
  - Should show "is repeating" or similar indicator (if you add that)

- [ ] Try closing & reopening the app
  - This triggers generation on app start

**What to do:**
```
Try: Close app → Reopen on a scheduled day → Should appear
If still doesn't work:
1. Check console for errors
2. Verify save/load is working (test other quests first)
3. Check if Quest.repeatedDays is being saved properly
```

---

### Problem: Quest appears multiple times

**Check:**
- [ ] Did you open app multiple times on same day?
- [ ] Check quest IDs - they should be different daily instances
  - Template ID: "quest-123"
  - Daily 1: "quest-123_2026-01-29T..."
  - Daily 2: "quest-123_2026-01-30T..." (next day)

**Fix:**
- The deduplication logic checks: same title + repeated days + same date
- If it's not working, might need to check the implementation

---

### Problem: Can't select days

**Check:**
- [ ] Did you check "Repeat Every Week" first?
  - Day selector only shows if repeat is checked

**What to do:**
1. Uncheck "Repeat Every Week"
2. Check it again
3. Days should appear
4. Select your days
5. Create quest

---

## 📝 Test Report Template

```
Date: ___________
Device: ___________
App Version: ___________

Test 1: Create repeated quest for today
- Expected: Quest appears immediately ✓/✗
- Notes: ___________

Test 2: Create repeated quest for another day
- Expected: No quest appears ✓/✗
- Notes: ___________

Test 3: Complete repeated quest
- Expected: Get rewards ✓/✗
- Rewards: ___________

Test 4: App restart
- Expected: Quest still there ✓/✗
- Notes: ___________

Overall Status: PASS / FAIL
Issues Found: ___________
```

---

## 🚀 What Should Work

After implementation:

1. ✅ **Quest Creation Form**
   - "Repeat Every Week" checkbox appears
   - Checking it shows day selector
   - Can select multiple days

2. ✅ **Repeated Quest Logic**
   - Templates saved with repeat info
   - Daily instances created automatically
   - No duplicates on app restart

3. ✅ **User Experience**
   - Repeated quests appear in regular quest list
   - No separation/special treatment
   - Complete normally for full rewards
   - Next scheduled day, auto-reappears

4. ✅ **Data Persistence**
   - Templates persist across app restarts
   - Daily instances persist
   - Rewards apply and save correctly

---

## 🎯 Success Criteria

The feature is **working correctly** when:

- ✅ User creates quest with repeat schedule
- ✅ Quest appears in list on scheduled days
- ✅ Quest is indistinguishable from manual quests
- ✅ Completing it gives full rewards
- ✅ It reappears on the next scheduled day
- ✅ Multiple repeats work together
- ✅ App restart doesn't break anything
- ✅ No duplicate quests created

---

## 🎬 Demo Scenario

**Setup:** Create these 3 quests on Monday:

```
1. "Morning Run" (Daily: Mon-Fri)
   - 80 XP, 15 Gold

2. "Gym Workout" (Mon, Wed, Fri)
   - 150 XP, 30 Gold

3. "Social Hangout" (Sat, Sun)
   - 100 XP, 25 Gold
```

**Monday (Today):**
- Two quests appear: "Morning Run" + "Gym Workout"
- "Social Hangout" doesn't appear (not weekend)

**Tuesday:**
- Only "Morning Run" appears (Wed/Fri for gym)
- Previous completed quests gone

**Wednesday:**
- "Morning Run" + "Gym Workout" both appear
- Both from templates, fresh instances

**Weekend (Sat):**
- Only "Social Hangout" appears
- Others don't appear (not weekday)

**Monday Again (Next week):**
- All three appear again in rotation
- Continues indefinitely until deleted

---

**Ready to test? Run the app and follow Test 1!** 🚀
