#!/usr/bin/env python3

"""
Script to update the orchestrator.py file to use a more generic approach
for handling multiple instances of any agent type.
"""

import re

# Path to the orchestrator file
file_path = '/Users/lakshaymahajan/PycharmProjects/agentic-ai/app/services/orcherstrator.py'

# Read the current content
with open(file_path, 'r') as file:
    content = file.read()

# Replace the agent counting logic with a more generic approach
agent_count_pattern = r'# Check if the LLM has already provided a comparison setup with multiple insights_agent entries\s+insights_comparison_setup = False\s+insights_agents_count = 0\s+if isinstance\(data, dict\) and "agents" in data:\s+insights_agents = \[a for a in data\.get\("agents", \[\]\) if a\.get\("name"\) == "insights_agent"\]\s+insights_agents_count = len\(insights_agents\)\s+if insights_agents_count > 1:\s+# LLM already provided comparison setup\s+insights_comparison_setup = True\s+log_error\(f"LLM provided {insights_agents_count} insights_agent entries for comparison"\)'

generic_count_code = '''# Count occurrences of each agent type in the LLM response
        agent_counts = {}
        agent_instance_counters = {}  # To track instance counts for each agent type
        
        if isinstance(data, dict) and "agents" in data:
            # Count how many times each agent appears in the response
            for agent_data in data.get("agents", []):
                agent_name = agent_data.get("name", "").strip()
                if agent_name:
                    agent_counts[agent_name] = agent_counts.get(agent_name, 0) + 1
                    
            # Log if we have multiple instances of any agent
            for agent_name, count in agent_counts.items():
                if count > 1:
                    log_error(f"LLM provided {count} {agent_name} entries")'''

content = re.sub(agent_count_pattern, generic_count_code, content)

# Replace the instance key logic to be generic for all agent types
instance_key_pattern = r'# Use a consistent approach for instance keys \(index-based for multiple instances\)\s+if insights_agents_count > 1 and agent_name == "insights_agent":\s+# For multiple instances of the same agent, use index-based naming\s+instance_key = f"{agent_name}_{i}"\s+else:\s+# For non-comparison queries or other agents, use the base name\s+instance_key = agent_name'

generic_instance_key_code = '''# Initialize instance counter for this agent type if needed
                if agent_name not in agent_instance_counters:
                    agent_instance_counters[agent_name] = 0
                
                # Use a consistent approach for instance keys
                # If there are multiple instances of this agent, use index-based naming
                if agent_counts.get(agent_name, 0) > 1:
                    instance_key = f"{agent_name}_{agent_instance_counters[agent_name]}"
                    agent_instance_counters[agent_name] += 1
                else:
                    # For single instances, use the base name
                    instance_key = agent_name'''

content = re.sub(instance_key_pattern, generic_instance_key_code, content)

# Write the updated content back to the file
with open(file_path, 'w') as file:
    file.write(content)

print("Successfully updated the orchestrator.py file to use a generic approach for agent instances.")
