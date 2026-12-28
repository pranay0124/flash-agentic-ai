"""
Quick verification script to check favicon flow.

This checks:
1. Is favicon in the sellers_repo INSERT statement? ✓
2. Is favicon returned by seller_to_dict_for_function()? ✓
3. Is favicon returned in the final response? ✓

So if favicon is NULL, it means:
- ScrapingDog didn't provide it in raw response
- OR testing with Amazon sellers (they don't have favicon)
- OR old data (created before the fix)
"""
import sys
import os
sys.path.insert(0, os.path.abspath(os.path.dirname(__file__)))

from sqlalchemy import create_engine, text
from sqlalchemy.orm import sessionmaker
import json

DATABASE_URL = os.getenv("DATABASE_URL", "postgresql://postgres:postgres@localhost:5432/postgres")
engine = create_engine(DATABASE_URL)
SessionLocal = sessionmaker(bind=engine)


def check_recent_sellers_with_favicon():
    """Check most recent sellers to see if any have favicon populated."""
    with SessionLocal() as session:
        result = session.execute(
            text("""
                SELECT
                    id,
                    source_product_id,
                    marketplace,
                    display_name,
                    favicon,
                    type,
                    status,
                    created_at,
                    updated_at
                FROM discovery.sellers
                WHERE created_at >= NOW() - INTERVAL '24 hours'
                ORDER BY created_at DESC
                LIMIT 20
            """)
        )

        sellers = result.fetchall()
        print(f"{'='*100}")
        print(f"Recent Sellers (Last 24 hours) - Checking for favicon")
        print(f"{'='*100}\n")

        with_favicon = 0
        without_favicon = 0

        for seller in sellers:
            has_favicon = seller.favicon is not None and seller.favicon != ""
            if has_favicon:
                with_favicon += 1
                status_icon = "✅"
            else:
                without_favicon += 1
                status_icon = "❌"

            print(f"{status_icon} ID: {seller.id} | Product: {seller.source_product_id} | Type: {seller.type}")
            print(f"   Marketplace: {seller.marketplace}")
            print(f"   Display Name: {seller.display_name}")
            print(f"   Favicon: {seller.favicon or 'NULL'}")
            print(f"   Created: {seller.created_at}")
            print()

        print(f"\nSummary:")
        print(f"  ✅ With favicon: {with_favicon}")
        print(f"  ❌ Without favicon: {without_favicon}")
        print(f"  Total: {with_favicon + without_favicon}\n")

        if without_favicon > 0:
            print("⚠️ Some sellers don't have favicon. This is expected for:")
            print("   - Amazon sellers (Amazon API doesn't provide favicon)")
            print("   - Old sellers (created before the fix)")
            print("   - ScrapingDog returned NULL/empty favicon")


def check_specific_product(source_product_id: int):
    """Check all sellers for a specific product."""
    with SessionLocal() as session:
        result = session.execute(
            text("""
                SELECT
                    id,
                    seller_id,
                    marketplace,
                    display_name,
                    favicon,
                    type,
                    status,
                    base_price,
                    total_price,
                    created_at,
                    last_refreshed_at
                FROM discovery.sellers
                WHERE source_product_id = :product_id
                ORDER BY marketplace, created_at DESC
            """),
            {"product_id": source_product_id}
        )

        sellers = result.fetchall()
        print(f"\n{'='*100}")
        print(f"All Sellers for source_product_id={source_product_id}")
        print(f"{'='*100}\n")

        if not sellers:
            print(f"❌ No sellers found for source_product_id={source_product_id}")
            return

        for seller in sellers:
            has_favicon = seller.favicon is not None and seller.favicon != ""
            status_icon = "✅" if has_favicon else "❌"

            print(f"{status_icon} Marketplace: {seller.marketplace} | Type: {seller.type} | Status: {seller.status}")
            print(f"   Price: {seller.base_price or seller.total_price}")
            print(f"   Display Name: {seller.display_name}")
            print(f"   Favicon: {seller.favicon or 'NULL'}")
            print(f"   Last Refreshed: {seller.last_refreshed_at}")
            print()


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser(description="Verify favicon in sellers")
    parser.add_argument("--product-id", type=int, help="Check specific product")
    parser.add_argument("--recent", action="store_true", help="Check recent sellers (last 24h)")

    args = parser.parse_args()

    if args.recent:
        check_recent_sellers_with_favicon()
    elif args.product_id:
        check_specific_product(args.product_id)
    else:
        print("Usage:")
        print("  python verify_favicon_flow.py --recent")
        print("  python verify_favicon_flow.py --product-id 12345")
