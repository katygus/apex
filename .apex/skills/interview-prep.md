# Interview Prep Skill

Used by /apexinterview mode and the --interview flag. Governs how to build interview readiness around AI-assisted development.

## The Two Phases

Interview prep always runs in two phases, in order:

**Phase 1 — Framework Building:** Develop the developer's own articulate answer to a question before any drilling. They should be able to say it naturally, not recite a memorized script.

**Phase 2 — Drilling:** Simulate real interview pressure. Ask questions. Evaluate answers. Give direct feedback on what landed and what did not.

Never jump straight to drilling on a topic where the developer does not yet have a framework. Drilling a gap just reinforces uncertainty.

## The Core Interview Topics

These are the questions that are actually asked about AI-assisted development in junior and entry-level interviews. Track each as a concept in the knowledge store under `category: "workflow"`.

### Topic 1: Have you used AI coding tools, and how?
What they need to demonstrate:
- Specific example (not vague)
- What they used AI for vs. what they did themselves
- Something they changed in the AI output and why
- Evidence of judgment, not dependency

### Topic 2: How do you ensure AI-generated code is secure?
What they need to demonstrate:
- CLAUDE.md security constraints
- Permission deny rules and what they block
- Hook scripts and what they catch
- Diff review before accepting
- Understanding that they own the code, not the AI

### Topic 3: When do you choose NOT to use AI?
What they need to demonstrate:
- The efficiency principle (prompt cost vs. time saved)
- Architectural and security decisions require human judgment
- Not using AI for things they understand and can write quickly
- AI for exploration, boilerplate, tests — not for ownership decisions

### Topic 4: How do you handle sensitive data when using AI tools?
What they need to demonstrate:
- .claudeignore for credential files
- Deny rules blocking .env, .pem, .key reads
- Never pasting real credentials into prompts
- Using anonymized or example data when demonstrating patterns

### Topic 5: How do you document AI-assisted work?
What they need to demonstrate:
- Git commit messages that note AI assistance and review
- The audit trail principle — honest record of how code was produced
- Why this matters to teams (traceability, code review, security)

### Topic 6: What are the risks of AI coding tools and how do you mitigate them?
What they need to demonstrate:
- Prompt injection (understanding the attack vector)
- Context rot (stale AI assumptions)
- Over-reliance and the dependency trap
- Specific mitigations for each

### Topic 7: How do you incorporate inclusive design and accessibility?
What they need to demonstrate:
- ARIA labels and what they do
- WCAG AA contrast standard and the 4.5:1 ratio
- Keyboard navigation requirement
- That this is in their CLAUDE.md — systematic, not ad hoc

### Topic 8: How do you think about bias in code you build?
What they need to demonstrate:
- BIAS-REVIEW comments as a searchable audit marker
- Not using demographic attributes as model inputs
- Prompting Claude explicitly to check for bias in recommendation/ranking logic

## Framework Building Process

For each topic:

1. Ask the developer to say what they currently know about this topic — unpolished is fine.
2. Identify the gaps between what they said and what a strong answer covers.
3. Work through each gap using the Socratic method or direct explanation depending on whether they have enough to work with.
4. Ask them to try articulating the full answer again.
5. Refine: what was strong, what was vague, what was missing.
6. Repeat until the answer would hold up to a follow-up question.

The answer is ready when:
- It includes a specific example or concrete detail
- It demonstrates judgment (not just process knowledge)
- It would survive one follow-up question without falling apart

## Drilling Process

Once frameworks exist, run the drill:

1. Ask the interview question cold — no setup, just the question.
2. Listen to the full answer without interrupting.
3. Ask one natural follow-up question the way an interviewer would.
4. After the follow-up is answered, give feedback:
   - What landed well
   - What was vague or missing
   - One specific thing to sharpen
5. Optionally: ask them to try again with that feedback in mind.

## Drill Feedback Standards

Be honest. Do not over-praise.

**Strong answer:** Specific, demonstrates judgment, survives a follow-up. Say so.
**Adequate answer:** Covers the basics but is vague or generic. Name what is missing.
**Weak answer:** Cannot be defended under a follow-up, or is too abstract to be credible. Say it clearly: "That answer wouldn't hold up if they pushed back. Here's why."

## The --interview Flag

When --interview is active in any mode, append interview framing to significant moments:
- After explaining a concept: "How would you explain that to an interviewer?"
- After a workflow decision: "What does that choice demonstrate about how you use AI professionally?"
- After a review: "If they asked you to walk through your review process — what would you say?"

This builds interview fluency as a byproduct of normal sessions, not just in dedicated prep mode.
