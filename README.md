# Ralph Loop

> "Software development now costs $1/hour. It's cheap. And not only is it cheap, you can do it autonomously."

Autonomous AI agent loop. Each iteration = fresh context window. This is the key.

## The Core Insight

**Context rot is the enemy.** Long conversations confuse AI. Ralph solves this by starting fresh each time.

```
┌─────────────────────────────────────────────┐
│ 1. Read tasks.json                           │
│ 2. Pick ONE task (let AI decide what's next) │
│ 3. Do it, test it, commit it                 │
│ 4. Mark done, exit                           │
│ 5. Next iteration = FRESH CONTEXT            │
└─────────────────────────────────────────────┘
```

**Git is your memory.** Context windows are arrays. The less you use, the less it slides, the better outcomes.

## Quick Start

```bash
# 1. Create your checklist
cp tasks.json.example tasks.json
# Edit with your tasks (keep them small!)

# 2. Run Ralph
chmod +x ralph.sh
./ralph.sh
```

## Files

| File | Purpose |
|------|---------|
| `ralph.sh` | The loop - spawns fresh Claude sessions |
| `prompt.md` | Instructions each session reads |
| `tasks.json` | Your checklist (you create this) |

## Learn the Screwdriver First

> "Don't start with the jackhammer like Ralph. Learn how to use a screwdriver first."

Run this by hand first. Watch it. Adjust. THEN let it rip unattended.

**Your job:** Keep the locomotive on the track. Engineer back pressure. We're locomotive engineers now.

## Golden Nuggets

- **Low control, high oversight** - Let AI pick the next task. You watch. Steer when needed.
- **Small tasks** - One task per iteration = one goal = clean context
- **Compaction is lossy** - Avoid long conversations. Start fresh.
- **This changes everything** - Rift between those who get it and those who don't

## Requirements

- `claude` CLI
- `jq` (`brew install jq` / `apt install jq`)

## Origin

Based on [Geoffrey Huntley's Ralph pattern](https://ghuntley.com/ralph/).

> "You can do Ralph by hand. It's all about deterministically maliicking the array."
