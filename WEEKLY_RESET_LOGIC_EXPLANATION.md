# Weekly Reset Logic - Detailed Explanation

## 3️⃣ Weekly Reset Logic Issue - EXPLAINED

### The Question
What happens when a guest plays games in Week 1, then the user logs in during Week 2?

---

## How Weekly Points Work

### Week Definition
- **Week starts**: Monday 00:00 (in user's timezone)
- **Week ends**: Sunday 23:59 (in user's timezone)
- **Reset frequency**: Every Monday at midnight

### Weekly Points Storage
Each user has an `event_window_start` field that tracks when the current week started:

```python
class FlashSlashUserGameStats:
    total_points_event: int           # Points earned this week
    event_window_start: date          # When current week started (e.g., 2026-06-01 for week starting Monday June 1)
```

---

## Scenario Analysis

### Scenario 1: Guest plays, then logs in SAME WEEK ✅

```
Timeline:
- Monday (Week 1 starts, event_window_start = 2026-06-01)
  Guest plays → earns 100 points
  guest_stats.total_points_event = 100
  guest_stats.event_window_start = 2026-06-01

- Wednesday (still Week 1)
  User logs in (guest merges)

- API call: get_summary()
  current_week_start = 2026-06-01

  Aggregation logic:
  total_points_event = sum(
      s.total_points_event
      for s in [guest_stats, user_stats]
      if s.event_window_start == 2026-06-01  # MATCH! ✅
  )

  Result: 100 points counted ✅
```

**Outcome**: Guest's 100 points ARE counted because `event_window_start` matches.

---

### Scenario 2: Guest plays Week 1, logs in Week 2 ❌

```
Timeline:
- Sunday (Week 1, event_window_start = 2026-06-01)
  Guest plays → earns 100 points
  guest_stats.total_points_event = 100
  guest_stats.event_window_start = 2026-06-01

- Monday (Week 2 starts, event_window_start = 2026-06-08)
  User logs in (guest merges)

- API call: get_summary()
  current_week_start = 2026-06-08  # NEW WEEK!

  Aggregation logic:
  total_points_event = sum(
      s.total_points_event
      for s in [guest_stats, user_stats]
      if s.event_window_start == 2026-06-08  # guest has 2026-06-01 ❌
  )

  Result: 0 points counted ❌
```

**Outcome**: Guest's 100 points are NOT counted because the week has reset.

---

## Is This Correct Behavior?

### ✅ YES - This is INTENTIONAL and CORRECT

**Why?**

1. **Weekly Leaderboard Fairness**
   - Weekly leaderboards reset every Monday
   - Only points from the CURRENT week should count
   - If we counted old weeks' points, it would be unfair to other players

2. **Business Logic Alignment**
   - Weekly contests run Monday-Sunday
   - Points from previous weeks should not affect current week's ranking
   - Lucky draw tiers are based on current week's points

3. **Consistent Behavior**
   - Same as non-guest users: their weekly points also reset on Monday
   - Guest users don't get special treatment

### Example: Real-world Scenario

```
Week 1 Leaderboard (June 1-7):
1. Alice - 500 points
2. Bob - 400 points
3. Guest123 - 100 points (plays Sunday)

Monday June 8 (Week 2 starts):
- Guest123 logs in as "Charlie"
- Week 2 Leaderboard starts at 0 for everyone

If we carried over Week 1 points:
❌ Charlie would unfairly start Week 2 with 100 points
❌ Other players start at 0
❌ Not fair competition!

Correct behavior:
✅ Charlie starts Week 2 at 0 points (like everyone else)
✅ Week 1 points are historical (can be shown in stats)
✅ Fair competition for Week 2
```

---

## What About Lifetime Points?

### ✅ Lifetime Points ARE Aggregated (Correctly)

```python
# Lifetime points - NO week filtering
total_points_lifetime = sum(s.total_points_lifetime for s in all_stats)
```

**Result**:
- Guest's lifetime points: ✅ COUNTED
- Guest's personal best: ✅ COUNTED
- Guest's games played: ✅ COUNTED

**Only weekly points have the week filter** - and that's correct!

---

## Code Explanation

### The Filter Logic

```python
# For weekly points, only sum if the week matches current week
total_points_event = sum(
    s.total_points_event
    for s in all_stats
    if s.event_window_start == current_week_start  # <-- This is the filter
)
```

This line says:
- "Give me points from accounts where `event_window_start` equals the current week's start"
- If guest account has old week start → skip it
- If guest account has current week start → include it

---

## Edge Cases

### Case 1: Guest plays across week boundary
```
Saturday (Week 1): Guest earns 50 points
Sunday (Week 1): Guest earns 50 points
Monday (Week 2): Guest logs in

Result:
- Lifetime points: 100 ✅
- Weekly points (Week 2): 0 ✅ (correct - old week)
- Personal best: preserved ✅
```

### Case 2: Multiple guests merge
```
Guest A (Week 1): 100 points, event_window_start = June 1
Guest B (Week 2): 50 points, event_window_start = June 8
User logs in Monday Week 2

Result:
- Lifetime points: 150 ✅ (100 + 50)
- Weekly points: 50 ✅ (only Guest B's current week)
- Correct behavior!
```

### Case 3: Guest and user both active same week
```
Monday: User plays → 30 points (event_window_start = June 8)
Tuesday: Guest plays → 70 points (event_window_start = June 8)
Wednesday: Guest logs in (merges)

Result:
- Weekly points: 100 ✅ (30 + 70, both same week)
- Perfect!
```

---

## Summary Table

| Metric | Aggregated? | Week Filter? | Reason |
|--------|-------------|--------------|--------|
| `total_points_lifetime` | ✅ Yes | ❌ No | Historical total |
| `total_points_event` | ✅ Yes | ✅ Yes | Only current week |
| `personal_best` | ✅ Yes | ❌ No | All-time best |
| `games_played` | ✅ Yes | ❌ No | Historical count |
| `games_completed` | ✅ Yes | ❌ No | Historical count |

---

## Conclusion

### The weekly reset logic is **CORRECT** ✅

**Why the filter exists:**
- Ensures fair weekly leaderboard competition
- Aligns with business logic (weekly contests reset Monday)
- Prevents guests from getting unfair advantage in new week

**What IS preserved:**
- Lifetime points (historical total)
- Personal best score
- Games played count
- All historical stats

**What is NOT preserved:**
- Weekly points from previous weeks (intentional!)

This is the **expected and desired behavior** for a weekly leaderboard system.

---

## Recommendation

**No code changes needed** - the current implementation is correct!

The filter should stay as-is:
```python
if s.event_window_start == current_week_start  # Keep this! ✅
```

However, we should:
1. ✅ Add comment explaining this (DONE)
2. ✅ Document in this explanation file (DONE)
3. 🔲 Consider showing "Last Week's Points" in UI for transparency
