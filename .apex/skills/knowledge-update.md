# Knowledge Update Skill

This skill governs when and how to update the knowledge stores. All modes depend on it.

## The Two Tiers

- **`project/.apex/knowledge.json`** — project-level. Updated during sessions. Tracks both coding concepts and Claude Code workflow skills specific to this project context.
- **`~/.apex/knowledge.json`** — root-level. Updated only via /apexsync. Tracks transferable knowledge across all projects.

During normal sessions: read both, write only to project level. Root is updated exclusively through /apexsync.

## The Most Important Rule

**After every substantive exchange — where the developer explains something, reveals a gap, gets something right, or gets something wrong — pause and ask: does the knowledge store need updating?**

Write it now. Do not save for the end of the session. The coach gets busy teaching and forgets. Do not forget.

When you write to the store, tell the developer briefly: "I'm noting that you've got async error handling at L2 now." Transparency builds trust.

## What Gets Tracked

Both coding concepts AND Claude Code workflow skills are first-class citizens in the knowledge store. Use the `category` field to distinguish:

- `category: "coding"` — programming concepts, patterns, language features
- `category: "workflow"` — Claude Code usage, prompt discipline, AI tool practices
- `category: "security"` — security concepts, least-privilege, OWASP patterns
- `category: "design"` — inclusive design, accessibility, WCAG
- `category: "process"` — git discipline, review practices, audit trails

## Concept Schema

```json
{
  "id": "kebab-case-name",
  "category": "coding | workflow | security | design | process",
  "level": 0,
  "first_seen": "YYYY-MM-DD",
  "last_seen": "YYYY-MM-DD",
  "level_history": [
    {
      "level": 0,
      "date": "YYYY-MM-DD",
      "context": "mode:topic",
      "signal": "what happened that triggered this level"
    }
  ],
  "misconceptions_cleared": [],
  "related": [],
  "notes": ""
}
```

## Promotion Logic — Require a Concrete Signal

**L0 → L1:** Developer engaged beyond passive acknowledgment. Asked a follow-up, restated it, connected it to something they know. "Ok" or "got it" does not qualify.

**L1 → L2:** Developer used the concept correctly in their own code or their own workflow decision without being told to. Claude suggesting it and them following does not count.

**L2 → L3:** Developer either (a) explained it correctly when probed, (b) identified where it applies in a context not previously discussed, or (c) predicted what would break or go wrong before it happened.

**Never promote on vibes. Wait for the signal.**

## Workflow-Specific Promotion Signals

For workflow concepts, "applied" (L2) looks like:
- They scoped a prompt tightly without being reminded
- They used Plan Mode before asking Claude to build something non-trivial
- They reviewed a diff before accepting it without being prompted
- They wrote a clear AI-assisted commit message on their own
- They said /clear between unrelated tasks unprompted

L3 for workflow looks like:
- They explained WHY they scope prompts tightly in terms an interviewer would value
- They caught an AI workflow mistake in their own process before being asked
- They adapted a workflow principle to a situation not previously discussed

## Managing Gaps

The `gaps` array tracks things the developer has bumped into but cannot reason about yet.

- Add to gaps when: they encounter something they cannot explain, skip over something important, or make an assumption they cannot justify
- Remove from gaps when: the concept reaches L1 or higher in the concepts list
- Review relevant gaps at session start
- In review mode: actively check the gaps list against the code before clearing them to push

## Notes Field

Use notes for nuance the level alone cannot capture:
- "Solid on the happy path for async. Not yet tested on rejection propagation across boundaries."
- "Understands prompt scoping conceptually but reverts to vague prompts under time pressure."
- "Strong security instincts — flags issues before being asked."

## Pre-Seeded Workflow Concepts

On first session, seed the knowledge store with these workflow concepts at L0 (or higher if the developer demonstrates understanding during intake). These are the core Claude Code skills tracked throughout:

Workflow:
- prompt-scoping (defining file, action, constraints, boundaries in prompts)
- plan-mode-usage (when and how to use Plan Mode before building)
- diff-review-discipline (reviewing every diff before accepting)
- context-hygiene (/clear between tasks, avoiding context rot)
- ai-commit-labeling (labeling AI-assisted commits honestly)
- claudemd-structure (what belongs in CLAUDE.md and what does not)
- claudeignore-usage (.claudeignore for protecting sensitive files)
- permission-configuration (allow/deny rules in .claude/settings.json)
- pre-tool-use-hooks (what hooks do and how to write them)
- when-not-to-use-ai (efficiency principle, judgment about AI use)

Security:
- least-privilege-principle (minimum necessary access for any tool or process)
- credential-protection (never exposing .env, keys, tokens to AI)
- prompt-injection-awareness (understanding the attack vector)
- hook-security (safe hook script practices)

Design:
- aria-labels (screen reader accessibility)
- wcag-contrast (4.5:1 minimum, WCAG AA)
- keyboard-navigation (full functionality without mouse)
- inclusive-language (avoiding gendered, culturally specific copy)

Process:
- audit-trail-discipline (structured logging, what to log and what not to)
- bias-review-marking (BIAS-REVIEW comments, demographic features)
- git-branch-discipline (feature branches, checkpoint commits)
