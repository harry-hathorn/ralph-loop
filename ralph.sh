#!/bin/bash
# Ralph Loop - Autonomous AI Agent
#
# The core idea: Each iteration starts with a FRESH context window.
# This avoids "context rot" and keeps the AI focused on ONE task at a time.
#
# How it works:
# 1. Read tasks.json to see what needs to be done
# 2. Start a NEW Claude Code session (fresh context!)
# 3. Claude reads the plan and picks ONE task to work on
# 4. Claude does the task, commits, and updates tasks.json
# 5. Loop repeats until all tasks are complete
#
# Usage: ./ralph.sh [max_iterations]

set -e

MAX_ITERATIONS=${1:-10}  # Default: 10 iterations
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TASKS_FILE="$SCRIPT_DIR/tasks.json"
PROMPT_FILE="$SCRIPT_DIR/prompt.md"

echo "=========================================="
echo "  Ralph Loop - Starting"
echo "  Max iterations: $MAX_ITERATIONS"
echo "=========================================="

# Check for tasks.json
if [ ! -f "$TASKS_FILE" ]; then
  echo "ERROR: tasks.json not found!"
  echo "Create tasks.json with your task checklist."
  echo "See tasks.json.example for the format."
  exit 1
fi

for i in $(seq 1 $MAX_ITERATIONS); do
  echo ""
  echo "=========================================="
  echo "  Iteration $i of $MAX_ITERATIONS"
  echo "=========================================="

  # Run Claude Code with the prompt
  # This creates a FRESH context window each time!
  cat "$PROMPT_FILE" | claude code --dangerously-skip-permissions 2>&1 || true

  # Check for completion signal
  # When all tasks are done, Claude outputs <RALPH_COMPLETE>
  if [ -f "$TASKS_FILE" ]; then
    REMAINING=$(jq '[.tasks[] | select(.done != true)] | length' "$TASKS_FILE" 2>/dev/null || echo "1")
    if [ "$REMAINING" -eq 0 ]; then
      echo ""
      echo "=========================================="
      echo "  All tasks complete!"
      echo "  Finished at iteration $i of $MAX_ITERATIONS"
      echo "=========================================="
      exit 0
    fi
  fi

  echo "Iteration $i done. Remaining tasks: $REMAINING"
  sleep 1
done

echo ""
echo "=========================================="
echo "  Reached max iterations ($MAX_ITERATIONS)"
echo "  Check tasks.json to see what's left"
echo "=========================================="
