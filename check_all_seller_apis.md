# All APIs Involving Sellers/Stores - Favicon Check

## Database Write Paths (Fixed ✅)

### 1. sellers_repo.py - INSERT #1 (Line 79) ✅
**Method:** `insert_sellers()`
**Column List:** Has `favicon` ✅
```python
INSERT INTO discovery.sellers
    (..., display_name, favicon, created_at, ...)
```

### 2. sellers_repo.py - INSERT #2 (Line 458) ✅
**Method:** `upsert_source_product_sellers_via_transaction()`
**Column List:** Has `favicon` ✅ (Just fixed)
```python
INSERT INTO discovery.sellers
    (..., display_name, favicon, created_at, ...)
```

---

## API Read Paths - Need to Check

Let me check each API endpoint to see if favicon is being returned...
