# Ralph Loop - Fresh Context Each Iteration

This is a **brand new context window**. You have no memory of previous iterations.

## Your Mission

Work through the checklist in `tasks.json` ONE task at a time until complete.

## Per Iteration

1. Read `tasks.json` - find tasks where `"done": false`
2. Pick **ONE** task - the most important next step
3. Execute:
   - Read the relevant code
   - Make changes
   - Test it works (run tests, typecheck, or verify)
   - Commit with clear message
4. Update `tasks.json` - set `"done": true` for completed task
5. If ALL tasks done, output: `<RALPH_COMPLETE>`

## Critical Rules

- **One task per iteration** - keeps context clean
- **Commit after each task** - git is your memory
- **Don't skip testing** - broken code compounds
- **Keep changes minimal** - only what's needed

## Why This Works

Each iteration = fresh slate. No context rot. No confusion.
Git preserves what was done. You only carry forward what's needed.

```
Iteration 1: Fresh context → Do task 1 → Commit → Exit
Iteration 2: Fresh context → Do task 2 → Commit → Exit
Iteration 3: Fresh context → Do task 3 → Commit → Exit
...
```

The loop continues until all tasks in `tasks.json` have `"done": true`.
