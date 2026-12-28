# Append Flow - Favicon Data Flow

## ✅ YES - Favicon Is Saved When Appending

When you append a URL, the favicon data **will be saved to the database** if ScrapingDog provides it.

## Complete Data Flow

### 1. ScrapingDog API Response
**File:** `app/tools/adapters/product_details_adapter/scrapingdog_immersive_adaptee.py:146-150`

ScrapingDog returns stores with `favicon` field:
```json
{
  "stores": [
    {
      "name": "Amazon",
      "price": "1000",
      "favicon": "https://example.com/favicon.ico",  // ← favicon from ScrapingDog
      "link": "https://amazon.in/product/...",
      "extensions": []
    }
  ]
}
```

**Line 149** verifies stores have favicon:
```python
if not stores or all(
    not s.get("name", "") and not s.get("favicon", "") and not s.get("extensions", "")
    for s in stores
):
```

### 2. Store Processing
**File:** `scrapingdog_immersive_adaptee.py:199`

Each store dict (with favicon) is added to `all_stores`:
```python
all_stores.append(store)  # store contains favicon from ScrapingDog
```

### 3. Marketplace & Brand Enrichment
**File:** `scrapingdog_immersive_adaptee.py:210-213`

```python
# Line 210: Add marketplace names (preserves all fields)
all_stores = fetch_marketplace_names_for_seller(all_stores)

# Line 213: Match with brands (preserves all fields including favicon)
all_stores = match_seller_names_with_brands(all_stores)
```

Both functions preserve the `favicon` field - they only add/update fields, don't remove any.

### 4. Return to Agent
**File:** `scrapingdog_immersive_adaptee.py:215`

```python
final_data["stores"] = all_stores  # Contains favicon
```

This becomes the `online_seller_map` in the append flow input.

### 5. Append Flow Receives Data
**File:** `price_refresh/app/flows/append_flow.py:110`

```python
raw_sellers = online_seller_map.get(external_product_id, [])
# raw_sellers contains stores with favicon field
```

### 6. Build Sellers
**File:** `append_flow.py:117-120`

```python
fresh_sellers = SellerBuilder.build_many(
    raw_sellers=raw_sellers,  # Contains favicon
    source_product_id=0,
)
```

**SellerBuilder extracts favicon:**
```python
# seller_builder.py:97
favicon = raw_seller.get('favicon')  # ✅ Extracted from raw data
```

### 7. Save to Database
**File:** `append_flow.py:134-137`

```python
lock_result = self.sellers_repo.upsert_source_product_sellers_via_transaction(
    fresh_sellers=fresh_sellers,  # Contains favicon
    source_product_id=0,
    source_product_params=source_product_params,
)
```

**Repository saves favicon:**
```python
# sellers_repo.py:458-461 (THE FIX WE MADE)
INSERT INTO discovery.sellers
    (..., display_name, favicon, created_at, ...)  # ✅ favicon in column list
```

## Summary

| Step | File | Favicon Status |
|------|------|----------------|
| 1. ScrapingDog API | scrapingdog_immersive_adaptee.py:146 | ✅ Provided by API |
| 2. Store processing | scrapingdog_immersive_adaptee.py:199 | ✅ Preserved in all_stores |
| 3. Marketplace enrichment | scrapingdog_immersive_adaptee.py:210 | ✅ Preserved |
| 4. Brand matching | scrapingdog_immersive_adaptee.py:213 | ✅ Preserved |
| 5. Append flow input | append_flow.py:110 | ✅ In raw_sellers |
| 6. SellerBuilder | seller_builder.py:97 | ✅ Extracted to Seller model |
| 7. Database INSERT | sellers_repo.py:461 | ✅ Saved to DB |

## When Favicon Will Be NULL

Even with append flow, favicon might be NULL if:

### 1. ScrapingDog Doesn't Provide It
If ScrapingDog's API returns:
```json
{
  "stores": [
    {
      "name": "Amazon",
      "price": "1000",
      "favicon": null,  // ← NULL from source
      "link": "..."
    }
  ]
}
```

Then favicon will be NULL in database (source data is NULL).

### 2. Amazon Marketplaces
For Amazon sellers, ScrapingDog might not provide favicon, resulting in NULL.

### 3. Certain Marketplaces
Some lesser-known marketplaces might not have favicon data available from ScrapingDog.

## Testing Append Flow with Favicon

To verify favicon is being saved:

```bash
# 1. Append a new URL (preferably non-Amazon)
curl -X POST http://localhost:8000/v1/append \
  --header 'Content-Type: application/json' \
  --header 'X-Customer-Id: 856bc6cf-36a7-4ca4-8acb-85538cc9186f' \
  --data '{
    "hash": "your-hash",
    "url": "https://flipkart.com/product/..."
  }'

# 2. Check the database for the new sellers
python verify_favicon_flow.py --recent
```

## Conclusion

**✅ YES** - When you append a URL:
1. ScrapingDog provides favicon in the API response
2. All processing steps preserve the favicon field
3. SellerBuilder extracts it
4. Repository saves it to database (after our fix)

**The favicon will be saved IF ScrapingDog provides it in the API response.**

If you're seeing NULL favicon after append, it means ScrapingDog's API didn't provide favicon for that particular marketplace/store.
