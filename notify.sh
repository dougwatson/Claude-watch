#!/bin/bash

NTFY_TOPIC="your-unique-topic-name-here"  # Change this to something unique

# Monitor for Claude Code prompts
claude "$@" 2>&1 | while IFS= read -r line; do
    echo "$line"
    
    # Detect when Claude Code needs input
    if echo "$line" | grep -qE "(y/n|\[y/N\]|Continue\?|Proceed\?|\?)"; then
        curl -H "Title: Claude Code" \
             -H "Priority: urgent" \
             -H "Tags: computer,question" \
             -d "Needs your input!" \
             "ntfy.sh/$NTFY_TOPIC"
    fi
done
