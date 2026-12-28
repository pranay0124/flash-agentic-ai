#!/usr/bin/env python3
"""
Test script for graph routing logic.
This script tests the updated routing logic to ensure query_sufficiency is not called twice.
"""
import json
from app.services.graph import build_graph
from logger import log_error


def test_routing_with_next_agent():
    """
    Test the graph routing with a state that includes next_agent.
    This should bypass query_sufficiency and route directly to Enhancer.
    """
    # Build the workflow graph
    workflow = build_graph()
    
    # Create a test state similar to what comes from api.py
    test_state = {
        'answer': None, 
        'customer_profile': {'countryCode': 'IN', 'isLoggedIn': True, 'userId': '62c460ff-da2f-4e38-bb8d-af0764249883'}, 
        'memory': [], 
        'next_agent': 'web_search_agent', 
        'query': 'red T-shirts for men', 
        'thread_id': 13799
    }
    
    log_error("=" * 80)
    log_error("STARTING TEST: Routing with next_agent")
    log_error(f"Initial state: {json.dumps({k: str(v) for k, v in test_state.items() if not isinstance(v, (dict, list))})}")
    
    # Stream the results and watch the logs
    try:
        for chunk in workflow.stream(test_state, stream_mode="values"):
            # In a real scenario, we'd be yielding these chunks, but for testing we'll log them
            log_error(f"Received chunk: {json.dumps({k: str(v) for k, v in chunk.items() if not isinstance(v, (dict, list))})}")
    except Exception as e:
        log_error(f"Error during workflow execution: {e}")
        import traceback
        log_error(traceback.format_exc())
    
    log_error("TEST COMPLETED")
    log_error("=" * 80)


def test_routing_with_is_sufficient():
    """
    Test the graph routing with a state that includes is_sufficient=True and next_agent.
    This should route directly to the agent, bypassing both query_sufficiency and Enhancer.
    """
    # Build the workflow graph
    workflow = build_graph()
    
    # Create a test state with is_sufficient flag
    test_state = {
        'answer': None, 
        'customer_profile': {'countryCode': 'IN', 'isLoggedIn': True, 'userId': '62c460ff-da2f-4e38-bb8d-af0764249883'}, 
        'memory': [], 
        'next_agent': 'product_search_agent', 
        'query': 'red T-shirts for men', 
        'thread_id': 13799,
        'is_query_sufficient': True
    }
    
    log_error("=" * 80)
    log_error("STARTING TEST: Routing with is_query_sufficient=True")
    log_error(f"Initial state: {json.dumps({k: str(v) for k, v in test_state.items() if not isinstance(v, (dict, list))})}")
    
    # Stream the results and watch the logs
    try:
        for chunk in workflow.stream(test_state, stream_mode="values"):
            log_error(f"Received chunk: {json.dumps({k: str(v) for k, v in chunk.items() if not isinstance(v, (dict, list))})}")
    except Exception as e:
        log_error(f"Error during workflow execution: {e}")
        import traceback
        log_error(traceback.format_exc())
    
    log_error("TEST COMPLETED")
    log_error("=" * 80)


if __name__ == "__main__":
    # Run the tests
    test_routing_with_next_agent()
    test_routing_with_is_sufficient()
