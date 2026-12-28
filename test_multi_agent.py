from langgraph.graph.state import CompiledStateGraph

from app.agents.product_follow_up_agent import ProductFollowUpState, ProductFollowUpAgent
from app.agents.product_search.product_details_agent import ProductDetailsAgent, ProductDetailsAgentState
from constant.event_type import SSEEventType
from typing import List, Any, Dict, cast, Optional, Callable, Awaitable

if __name__ == "__main__":
    import sys
    from logger import log_error, log_debug

    # Create the agent
    agent = ProductFollowUpAgent()


    # Set up a simple stream handler for testing
    def stream_handler(message, event_type=SSEEventType.UPDATE):
        log_debug(f"Stream: {event_type} - {message}")


    customer_profile= {"countryCode": "IN", "isLoggedIn": True, "userId": "62c460ff-da2f-4e38-bb8d-af0764249883"}
    # Create initial state with test data
    initial_state = ProductFollowUpState(
        stream_handler=stream_handler,
        customer_profile=customer_profile,
        query= "what is the composition of this product",
        channel="WHATSAPP",
    )
    #https://www.flipkart.com/noise-crew-1-38-round-display-bluetooth-calling-metallic-finish-ip68-rating-smartwatch/p/itmf418910871368?pid=SMWGKXECDMVXFPGN&lid=LSTSMWGKXECDMVXFPGNJXOKI0&marketplace=FLIPKART&store=ajy&srno=b_1_1&otracker=browse&fm=organic&iid=en_auGbYdv4HaOPkpWMq1i_1dRKdXOFcrXxoP8CpiAZMxpA5UMtFKn1RAhZmck7ji6okuLLtMAsbN8Q23Oh6OTLQg%3D%3D&ppt=browse&ppn=browse&ssid=km5gyu59z40000001752214090407
    initial_state["product_name"] = "Maybelline New York Superstay Teddy Tint Lip and Cheek Color - Wild At Heart (5 ml)"
    initial_state["product_id"] = "15326369052776231555"
    #initial_state["product_name"] = "Noise Crew 1.38 Round Display Bluetooth Calling Metallic Finish IP68 Rating Smartwatch"

    # Run the agent
    try:
        compiled_agent = agent.compile()
        product_search_result = cast(CompiledStateGraph, compiled_agent).invoke(initial_state)

        # Print results
        log_debug("Agent execution completed")
        if "product_detail" in product_search_result:
            product = product_search_result["product_detail"]
            log_debug(f"Product: {product.get('title', 'Unknown')}")
            log_debug(f"Average Rating: {product.get('avg_rating', 'N/A')}")
            log_debug(f"Total Reviews: {product.get('total_rating_count', 0)}")
            log_debug(f"Specifications: {len(product.get('specifications', []))} items")
            log_debug(f"Reviews: {len(product.get('aggregated_reviews', []))} items")
        else:
            log_debug("No product details found in result")
    except Exception as e:
        log_error(f"Error running agent: {e}")