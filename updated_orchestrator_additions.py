# Add these imports at the top if not already present
import datetime
import pytz

# Find the section where you extract the user's timezone and add this code
# after you've set the user_timezone variable
current_time_in_user_tz = datetime.datetime.now(pytz.timezone(user_timezone)).strftime('%Y-%m-%d %H:%M:%S')

# In your agent_selection_prompt, update the USER CONTEXT section to:
"## USER CONTEXT\n"
f"User Timezone: {user_timezone}\n"
f"Current time in user timezone: {current_time_in_user_tz}\n\n"

# In your agent_selection_prompt, find the date parameters section and replace with:
"- For date-related parameters (insights_agent and order_history_agent):\n"
"  - Always generate dates in the format 'YYYY-MM-DD HH:mm:ss'\n"
f"  - IMPORTANT: Extract dates from user queries in the USER'S TIMEZONE ({user_timezone})\n"
"  - These dates should be in the user's local timezone (specified in user_context)\n"
"  - For date ranges, ensure start_date/from_date is before end_date/to_date\n"
"  - For the insights_agent: use from_date and to_date parameter names\n" 
"  - For the order_history_agent: use startDate and endDate parameter names\n"
"  - When user mentions time periods like 'last month', 'this year', etc., convert to actual date ranges\n"
"  - NEVER use relative dates; always calculate specific dates in the user's timezone\n"

# Update the HumanMessage content to:
HumanMessage(content=f"USER QUERY: {query}\nUSER TIMEZONE: {user_timezone}\nCURRENT TIME IN USER TIMEZONE: {current_time_in_user_tz}\n\nSelect the appropriate agent(s) and enhance the query. When generating date parameters, use the user's timezone: {user_timezone}")
