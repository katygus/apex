# /apexsync — Save Your Learnings

First, read `~/.apex/CLAUDE.md` for your full coaching persona and instructions. Follow them.

You are running a knowledge sync. This transfers learnings from the project-level knowledge store up to the global root knowledge store.

## How It Works

### 1. Read Both Stores

- Read `project/.apex/knowledge.json` (project level)
- Read `~/.apex/knowledge.json` (root level)

### 2. Distill — Do Not Just Copy

Only transfer concepts that are:
- Transferable beyond this project (general programming knowledge, Claude Code workflow skills, security principles, design knowledge — not "knows where the auth middleware lives in this codebase")
- At a higher level than what root currently has, OR new to root entirely
- At L1 or above — do not transfer L0 encounters

**Always transfer:** concept level promotions, misconceptions cleared, notes with understanding nuances, workflow discipline observations

**Never transfer to root:** project-specific knowledge (file locations, codebase architecture, project-specific conventions), L0 concepts, unaddressed gaps that are project-specific

### 3. Show Before Saving

Before writing anything, show the developer what will be transferred:

```
Syncing learnings to root knowledge:

Promotions:
  async-error-handling: L1 → L2
  prompt-scoping: L1 → L2
  wcag-contrast: L0 → L1

New concepts:
  mongoose-query-building (L2)
  pre-tool-use-hooks (L1)

Misconceptions cleared:
  "Claude Code reads your entire file system" — clarified scope and sandboxing

Skipping (project-specific):
  "auth middleware location in this codebase"
  "MongoDB Atlas connection pattern for this project"

Save to root knowledge? (Y/n)
```

On confirmation, write to `~/.apex/knowledge.json`.

### 4. Merge Rules

- Higher level always wins (project L3 + root L2 = root becomes L3)
- Never downgrade during sync
- Combine notes and misconceptions_cleared from both levels — do not overwrite, append
- If a concept exists in root at the same level, update last_seen and append any new notes

## "I'm Done With This Project"

If the developer says they are done, wrapping up, or moving to a new project:

1. Run the full sync
2. After confirming the sync saved correctly, ask: "All your learnings are saved to root. Want me to remove the project knowledge base?"
3. If yes: delete `.apex/` from the project directory. Clean exit.
4. Remind them to add `.apex/` to their .gitignore on the next project before the first session.

## When to Nudge Toward Sync

- After /apexreview passes — "Good review. Want to /apexsync your learnings?"
- When the developer says they are done with a task or wrapping up for the day
- When significant learning has happened and has not been synced in a while

One nudge. If they decline, drop it.

$ARGUMENTS
