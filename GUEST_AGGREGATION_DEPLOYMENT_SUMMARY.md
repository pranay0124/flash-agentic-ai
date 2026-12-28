# Guest Stats Aggregation - Deployment Summary

## 📊 Overview

**PR:** #2028 - Aggregate game stats from guest accounts after user login
**Branch:** `feature/guest-user-stats-aggregation`
**Status:** ⚠️ Fixes needed before production deployment

---

## ✅ What Works (Already Merged)

### Core Features Implemented
1. **Guest Aggregation Repository** (`customer_guest_repo.py`)
   - Fetches all guest IDs merged into a user
   - Graceful degradation on errors

2. **SPL Game Aggregation** (`spl_game_repo.py`)
   - `get_aggregated_stats()` - Combines stats from user + guests
   - `get_aggregated_daily_limit()` - Enforces limits across accounts
   - `user_aggregated_session_counts_between()` - Aggregates wins/losses

3. **Flash Slash Aggregation** (`flash_slash_session_service.py`)
   - `_get_aggregated_stats()` - Combines games, points, personal best
   - `_get_aggregated_daily_limit()` - Enforces 10 games/day limit
   - Updated all API methods to use aggregation

4. **SPL Summary Service** (`spl_summary_service.py`)
   - Uses aggregated stats and daily limits
   - Uses aggregated session counts

5. **Documentation**
   - `WEEKLY_RESET_LOGIC_EXPLANATION.md` (256 lines)
   - Comprehensive explanation of edge cases

---

## ❌ Critical Bugs Found & Fixed

### Bug 1: SQL TypeError - Tuple Access ✅ FIXED
**Commit:** `f2cebb33`

**Error:**
```python
AttributeError: 'tuple' object has no attribute 'id'
SQL: WHERE user_id IN (%(user_id_1_1)s::UUID)
```

**Root Cause:**
```python
# ❌ WRONG (query returns tuples)
guest_ids = session.query(CustomerGuest.id).all()
all_ids.extend([row.id for row in guest_ids])

# ✅ CORRECT
all_ids.extend([row[0] for row in guest_ids])
```

**Location:** `discovery/app/repositories/customer_guest_repo.py:42`

**Impact:** **CRITICAL** - Blocks ALL aggregation features, causes 500 errors

---

### Bug 2: Personal Best Comparison Inconsistency ✅ FIXED
**Commit:** `32af0065`

**Issue:**
- Main path: Uses `>`  (score must beat PB)
- Idempotency path: Used `>=` (score equal to PB counted as new best)
- Get result path: Used `>=`

**Fix:** Changed all to use `>` (consistent behavior)

**Location:**
- `discovery/app/services/flash_slash_session_service.py:263`
- `discovery/app/services/flash_slash_session_service.py:421`

**Impact:** MEDIUM - Wrong "new best" flag when score equals PB

---

### Bug 3: Inline Imports ✅ FIXED
**Commit:** `2d600fdb`

**Issue:** `week_start_date` imported inside methods (3 occurrences)

**Fix:** Moved to module-level imports

**Impact:** LOW - Code style/consistency only

---

## 🗄️ Database Architecture

### Important: Multi-Database Setup

| Table | Database | Schema | Purpose |
|-------|----------|--------|---------|
| `customer_guest` | **PROD DB** | `public` | Guest → User mapping |
| `spl_user_game_stats` | **Cortex DB** | `discovery` | SPL game stats |
| `flash_slash_user_game_stats` | **Cortex DB** | `discovery` | Flash Slash stats |

**Implication:** The `CustomerGuestRepository` queries PROD DB, while game repositories query Cortex DB. Ensure both connections are configured correctly.

### `customer_guest` Table Schema
```sql
CREATE TABLE public.customer_guest (
    id UUID PRIMARY KEY,                      -- guest_id
    device_id UUID NOT NULL,
    merged_into_customer_id UUID,             -- user_id (NULL for active guests)
    metadata JSONB,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

-- Indexes
CREATE INDEX idx_guest_merged_customer ON customer_guest(merged_into_customer_id);
CREATE UNIQUE INDEX uniq_guest_device_id_active ON customer_guest(device_id)
    WHERE merged_into_customer_id IS NULL;
```

---

## 🚀 Deployment Steps

### 1. Pre-Deployment Checklist

- [ ] **Verify all fix commits are on target branch:**
  ```bash
  git log --oneline | grep -E "f2cebb33|32af0065|2d600fdb"
  ```

- [ ] **Verify database connections:**
  - PROD DB connection configured for `customer_guest` queries
  - Cortex DB connection for game stats queries

- [ ] **Verify `customer_guest` table exists and has data:**
  ```sql
  -- PROD DB
  SELECT COUNT(*) FROM public.customer_guest WHERE merged_into_customer_id IS NOT NULL;
  ```

- [ ] **Run unit tests** (after fixing FakeRepo mocks):
  ```bash
  pytest tests/discovery/services/test_spl_session_service_helpers.py
  pytest tests/discovery/services/test_spl_core_services.py
  ```

---

### 2. Deployment Sequence

```bash
# 1. Checkout and pull latest
git checkout feature/guest-user-stats-aggregation
git pull origin feature/guest-user-stats-aggregation

# 2. Verify commits
git log --oneline -5
# Should see:
# f2cebb33 fix: correct tuple access in guest ID query
# 2d600fdb refactor: move week_start_date imports to module level
# 32af0065 fix: use consistent personal best comparison

# 3. Merge to main (if not already merged)
git checkout main
git merge feature/guest-user-stats-aggregation

# 4. Deploy to server
# [Your deployment process here]

# 5. Restart services
# [Your restart process here]
```

---

### 3. Post-Deployment Verification

**Immediate Checks:**
```bash
# 1. Check server is up
curl -s -o /dev/null -w "%{http_code}" http://localhost:8001/v1/discovery/spl/summary

# 2. Test SPL summary (should not error)
curl -X GET "http://localhost:8001/v1/discovery/spl/summary" \
  -H "Authorization: Bearer TOKEN" \
  -H "X-User-Context: USER_CONTEXT" \
  -H "X-Country-Code: IN"

# 3. Check logs for SQL errors
tail -f /path/to/logs | grep -i "attributeerror\|tuple"
```

**Expected:** 200 OK, no AttributeError

---

### 4. Run Full Test Suite

Use the comprehensive test guide: `GAMING_API_TEST_GUIDE.md`

Key tests:
- [ ] SPL Summary returns aggregated stats
- [ ] Flash Slash Summary returns aggregated stats
- [ ] Personal best comparison (score = PB → isNewBest = false)
- [ ] Daily limits enforced across accounts
- [ ] Weekly reset filter works correctly

---

## 🔍 Monitoring & Validation

### Log Monitoring

**Look for:**
```
✅ GOOD: "User {uuid} has X merged guest account(s)"
❌ BAD: "AttributeError: 'tuple' object has no attribute 'id'"
❌ BAD: "Failed to fetch guest IDs for user"
```

**Grace degradation logs:**
```
WARNING: Failed to fetch guest IDs for user {uuid}: {error}. Falling back to user_id only.
```
This is OK - ensures API doesn't fail completely.

---

### Performance Monitoring

**Query Performance:**
- Monitor `get_all_user_ids()` execution time
- Should be <10ms for users with <5 merged guests
- Index on `merged_into_customer_id` should make this fast

**API Latency:**
- Summary APIs may be slightly slower (extra query + aggregation)
- Expected impact: +10-20ms max
- Monitor P95/P99 latencies

---

### Data Validation

**Spot Check Aggregation:**
```sql
-- PROD DB: Get a user with merged guests
SELECT
    merged_into_customer_id AS user_id,
    COUNT(*) AS guest_count,
    ARRAY_AGG(id) AS guest_ids
FROM public.customer_guest
WHERE merged_into_customer_id IS NOT NULL
GROUP BY merged_into_customer_id
HAVING COUNT(*) > 0
LIMIT 10;

-- CORTEX DB: Verify stats add up correctly
-- (Manual verification with user_id + guest_ids from above)
```

---

## ⚠️ Rollback Plan

If critical issues occur:

```bash
# 1. Identify last working commit
git log --oneline main

# 2. Revert the problematic commits
git revert f2cebb33 2d600fdb 32af0065 81d9f413

# 3. Or revert entire feature
git checkout main
git revert -m 1 <merge_commit_hash>

# 4. Deploy and restart
```

**Alternative:** Feature flag to disable guest aggregation
```python
# In services, add:
if not feature_flags.get("guest_aggregation_enabled"):
    return [user_id]  # Don't aggregate
```

---

## 📈 Success Metrics

### Week 1 After Deployment
- [ ] Zero AttributeError incidents
- [ ] API latency within acceptable range (+20ms max)
- [ ] No user complaints about missing stats
- [ ] Guest aggregation logs showing activity
- [ ] Daily limit enforcement working (no bypasses)

### Long Term
- [ ] User retention improves (guests don't lose progress)
- [ ] Fewer complaints about lost game data
- [ ] Leaderboard integrity maintained
- [ ] No gaming of daily limits

---

## 🐛 Known Limitations

1. **Cross-database queries:** `customer_guest` in PROD DB, stats in Cortex DB
   - Repository makes separate queries (cannot use JOIN)
   - Acceptable performance for <10 guests per user

2. **Weekly reset filtering:** Guest stats from previous weeks not included
   - **This is intentional and correct**
   - See `WEEKLY_RESET_LOGIC_EXPLANATION.md` for rationale

3. **No guest merge history:** Cannot see when a guest was merged
   - Could add `merged_at` timestamp if needed

---

## 📞 Support & Troubleshooting

### Common Issues

**Issue:** "Internal Server Error" on summary APIs
- **Cause:** Tuple access bug (f2cebb33 not deployed)
- **Fix:** Deploy the fix commit

**Issue:** Weekly points don't include old guest games
- **Cause:** Working as designed (weekly reset filter)
- **Fix:** This is correct behavior, see docs

**Issue:** Personal best not updating correctly
- **Cause:** Comparison logic bug (32af0065 not deployed)
- **Fix:** Deploy the fix commit

**Issue:** User can bypass daily limit
- **Cause:** Aggregation not working
- **Check:** Logs for "Failed to fetch guest IDs"
- **Fix:** Fix database connection or query issue

---

## 📝 Testing Checklist Summary

Before marking as production-ready:

### Code Quality
- [x] Fix committed: Tuple access bug
- [x] Fix committed: Personal best comparison
- [x] Fix committed: Import locations
- [ ] Unit tests updated (FakeRepo mocks)
- [ ] Unit tests passing

### Functionality
- [ ] SPL summary works without errors
- [ ] Flash Slash summary works without errors
- [ ] Daily limits enforced across accounts
- [ ] Weekly reset filter works correctly
- [ ] Personal best logic correct (> not >=)
- [ ] Graceful degradation on DB errors

### Performance
- [ ] API latency acceptable
- [ ] Query performance acceptable
- [ ] No memory leaks
- [ ] Database connections stable

### Documentation
- [x] WEEKLY_RESET_LOGIC_EXPLANATION.md
- [x] GAMING_API_TEST_GUIDE.md
- [x] This deployment summary

---

## 🎯 Final Recommendation

**Status:** ⚠️ **ALMOST READY - Critical fix deployed, testing needed**

**Must Do Before Production:**
1. ✅ Deploy commit `f2cebb33` (tuple access fix) - **CRITICAL**
2. ✅ Deploy commit `32af0065` (personal best fix) - **IMPORTANT**
3. ✅ Deploy commit `2d600fdb` (import refactor) - **MINOR**
4. ⚠️ Run full test suite from `GAMING_API_TEST_GUIDE.md`
5. ⚠️ Monitor logs for first hour after deployment
6. 🔲 Update unit tests (recommended but not blocking)

**Risk Level:** LOW (after deploying fixes)
- Graceful degradation on errors
- Read-only operations (no data corruption risk)
- Isolated to gaming features

**Expected Impact:** **POSITIVE**
- Better user experience (stats persist after login)
- Fair leaderboard competition
- Prevents daily limit abuse

---

**Prepared by:** Claude Sonnet 4.5
**Date:** 2026-06-10
**PR:** #2028
