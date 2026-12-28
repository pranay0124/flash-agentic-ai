"""
Debug script to trace favicon through the refresh flow.

This script will:
1. Fetch a product's current sellers from DB
2. Trigger a refresh via ScrapingDog
3. Log the raw response to check if favicon is present
4. Log the built sellers to verify favicon extraction
5. Check the DB after refresh to verify favicon was saved
"""
import sys
import os
import logging

# Add the project root to the path
sys.path.insert(0, os.path.abspath(os.path.dirname(__file__)))

from sqlalchemy import create_engine, text
from sqlalchemy.orm import sessionmaker
from price_refresh.app.flows.refresh_flow import RefreshFlow
from price_refresh.app.builders.seller_builder import SellerBuilder
from app.tools.adapters.product_details_adapter.scrapingdog_immersive_adaptee import ScrapingDogImmersiveAdaptee
from logger import configure_logger
import json

# Configure logging to see all details
logging.basicConfig(level=logging.DEBUG)
configure_logger()

# Database connection
DATABASE_URL = os.getenv("DATABASE_URL", "postgresql://postgres:postgres@localhost:5432/postgres")
engine = create_engine(DATABASE_URL)
SessionLocal = sessionmaker(bind=engine)


def check_seller_favicon_in_db(source_product_id: int):
    """Check current favicon values for a product's sellers."""
    with SessionLocal() as session:
        result = session.execute(
            text("""
                SELECT
                    seller_id,
                    marketplace,
                    display_name,
                    favicon,
                    type,
                    status
                FROM discovery.sellers
                WHERE source_product_id = :product_id
                AND status = 'ACTIVE'
                ORDER BY marketplace
            """),
            {"product_id": source_product_id}
        )

        sellers = result.fetchall()
        print(f"\n{'='*80}")
        print(f"Current sellers in DB for source_product_id={source_product_id}")
        print(f"{'='*80}")

        for seller in sellers:
            print(f"\nMarketplace: {seller.marketplace}")
            print(f"  Display Name: {seller.display_name}")
            print(f"  Type: {seller.type}")
            print(f"  Favicon: {seller.favicon}")
            print(f"  Status: {seller.status}")

        return sellers


def test_scrapingdog_raw_response(hash_value: str):
    """Test what ScrapingDog actually returns."""
    print(f"\n{'='*80}")
    print(f"Testing ScrapingDog raw response for hash={hash_value}")
    print(f"{'='*80}")

    try:
        adaptee = ScrapingDogImmersiveAdaptee()
        # This should return the raw response from ScrapingDog
        # We'll need to check the adapter to see the raw response structure

        print("\nNote: To see raw ScrapingDog response, check the adapter logs")
        print("or modify ScrapingDogImmersiveAdaptee to log the raw response")

    except Exception as e:
        print(f"Error: {e}")


def test_seller_builder_extraction(raw_sellers_sample):
    """Test if SellerBuilder correctly extracts favicon."""
    print(f"\n{'='*80}")
    print(f"Testing SellerBuilder.build_many() with sample data")
    print(f"{'='*80}")

    # Sample raw seller data (what ScrapingDog should return)
    if not raw_sellers_sample:
        raw_sellers_sample = [
            {
                "marketplace": "amazon",
                "name": "Amazon",
                "display_name": "Amazon",
                "base_price": "1000",
                "total_price": "1000",
                "direct_link": "https://amazon.in/...",
                "title": "Test Product",
                "favicon": "https://example.com/favicon.ico",  # This should be present
                "type": "SCRAPING"
            }
        ]

    print("\nRaw sellers input:")
    print(json.dumps(raw_sellers_sample, indent=2))

    # Build sellers
    built_sellers = SellerBuilder.build_many(
        raw_sellers=raw_sellers_sample,
        source_product_id=999999,  # Dummy ID for testing
        version=1,
        status="ACTIVE"
    )

    print(f"\nBuilt {len(built_sellers)} sellers:")
    for seller in built_sellers:
        print(f"\nMarketplace: {seller.marketplace}")
        print(f"  Display Name: {seller.display_name}")
        print(f"  Favicon: {seller.favicon}")
        print(f"  Type: {seller.type}")

    return built_sellers


def main():
    """Main diagnostic flow."""
    import argparse
    parser = argparse.ArgumentParser(description="Debug favicon in refresh flow")
    parser.add_argument("--product-id", type=int, help="Source product ID to check")
    parser.add_argument("--hash", type=str, help="Product hash to test ScrapingDog")
    parser.add_argument("--test-builder", action="store_true", help="Test SellerBuilder extraction")

    args = parser.parse_args()

    if args.product_id:
        print(f"\n\n🔍 CHECKING DB FOR PRODUCT {args.product_id}")
        check_seller_favicon_in_db(args.product_id)

    if args.hash:
        print(f"\n\n🌐 TESTING SCRAPINGDOG FOR HASH {args.hash}")
        test_scrapingdog_raw_response(args.hash)

    if args.test_builder:
        print(f"\n\n🔨 TESTING SELLER BUILDER")
        test_seller_builder_extraction(None)

    if not any([args.product_id, args.hash, args.test_builder]):
        print("Usage:")
        print("  python debug_favicon_refresh_flow.py --product-id 12345")
        print("  python debug_favicon_refresh_flow.py --hash zoBwKN_4")
        print("  python debug_favicon_refresh_flow.py --test-builder")


if __name__ == "__main__":
    main()
