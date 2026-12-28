# Agentic AI System

A sophisticated agent-based search and information retrieval system that provides personalized shopping experiences, order history insights, and product discovery capabilities.

## Features

- **Multi-Agent Architecture**: Modular design with specialized agents for different tasks
- **Product Search**: Advanced product search with filtering and ranking
- **Order History**: Personalized order history retrieval and analysis
- **Shopping Insights**: Data-driven shopping recommendations and insights
- **Brand Search**: Comprehensive brand discovery and information
- **Web Search**: General web search capabilities

## Prerequisites

- Python 3.8+
- pip (Python package manager)
- Virtual environment (recommended)

## Installation

1. Clone the repository:
   ```bash
   git clone git@github.com:flashco-tech/agentic-ai.git
   cd agentic-ai
   ```

2. Create and activate a virtual environment:
   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   ```

3. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```

## Configuration

Create a `.env` file in the project root with the following environment variables:

```env
# API Keys
OPENAI_API_KEY=your_openai_api_key
GEMINI_API_KEY=your_gemini_api_key
SERPAPI_API_KEY=your_serpapi_key

# Service URLs
BRAND_SEARCH_API_BASE_URL=your_brand_search_api_url
INSIGHTS_API_BASE_URL=your_insights_api_url
ORDER_HISTORY_API_BASE_URL=your_order_history_api_url

# AWS Configuration (if applicable)
AWS_PROFILE=your_aws_profile
AWS_REGION=your_aws_region

# Environment
ENVIRONMENT=dev  # or 'prod' for production
PYTHONUNBUFFERED=1

# LangSmith (optional)
LANGSMITH_TRACING=true
LANGSMITH_ENDPOINT=https://api.smith.langchain.com
LANGSMITH_API_KEY=your_langsmith_api_key
LANGSMITH_PROJECT=agentic-ai

# PostHog (optional) - can run alongside LangSmith
POSTHOG_API_KEY=phc-your_posthog_api_key
POSTHOG_HOST=https://us.i.posthog.com
```

## Running the Application

### Development Mode

```bash
uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

The API will be available at `http://localhost:8000`

### Production Mode

For production, use a production-ready ASGI server like Uvicorn with Gunicorn:

```bash
gunicorn -k uvicorn.workers.UvicornWorker -w 4 -k uvicorn.workers.UvicornWorker main:app
```

## API Endpoints

- `POST /api/search` - Perform a search query
- `GET /api/health` - Health check endpoint
- `POST /api/chat` - Chat with the AI agent

## Available Agents

1. **ProductSearchAgent**: Handles product search and discovery
2. **OrderHistoryAgent**: Manages order history retrieval
3. **InsightsAgent**: Provides shopping insights and recommendations
4. **BrandsAgent**: Handles brand-related queries
5. **WebSearchAgent**: Performs general web searches
6. **QuerySufficiencyAgent**: Determines if a query has enough information

## Testing

This project includes a comprehensive unit testing framework with modular test structure.

### Running Tests

**Option 1: Main Test Runner (Recommended)**
```bash
python3 test_main.py
```
This runs all test modules and provides aggregated results with detailed reporting.

**Option 2: Individual Test Modules**
```bash
python3 test_simple.py    # Basic functionality tests
python3 test_utils.py     # Utility functions tests  
python3 test_services.py  # Service layer tests
```

**Option 3: With pytest (if installed)**
```bash
pytest test_simple.py -v
```

### Test Structure

- `test_main.py` - Main test runner that imports and runs all test modules
- `test_simple.py` - Basic functionality and assertion tests
- `test_utils.py` - Utility function tests (formatting, validation, etc.)
- `test_services.py` - Service layer tests (user management, business logic)

### Test Features

- **Modular Design**: Each test module can run independently
- **Aggregated Results**: Main runner provides comprehensive summary
- **No External Dependencies**: Tests run with pure Python 3
- **Detailed Reporting**: Shows passed/failed counts with timing
- **Easy Extension**: Add new test modules by creating test files with `run_tests()` function

### Adding New Tests

1. Create a new test file (e.g., `test_mymodule.py`)
2. Implement test classes and methods
3. Add a `run_tests()` function that returns `(passed, failed)` counts
4. Import and add to `test_main.py` modules list

### Example Output
```
🧪 Unit Test Runner
============================================================
✅ Simple Functions      5/5  tests passed
❌ Utilities             3/4  tests passed  
✅ Services              6/6  tests passed
------------------------------------------------------------
📈 TOTAL: 14/15 tests passed
⏱️  Total time: 0.00 seconds
```

---

*Note: Make sure to never commit sensitive information like API keys or credentials to version control.*