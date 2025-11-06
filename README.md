For a Linux server, you'll need to send push notifications to your phone/watch since there's no direct connection. Here are the best approaches:
Option 1: ntfy.sh (Recommended - Free & Easy)
On your Linux server:

Create the wrapper script (~/bin/claude-notify.sh):

bash#!/bin/bash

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

Make it executable:

bashchmod +x ~/bin/claude-notify.sh
On your iPhone/Apple Watch:

Install the ntfy app from the App Store
Subscribe to your topic: your-unique-topic-name-here
The app will automatically sync to your Apple Watch
# Claude-watch
