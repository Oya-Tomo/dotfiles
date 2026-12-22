---
name: kentou
description: >
  Weigh a choice by generating at least three distinct candidates and listing each one's merits and drawbacks
  with as little bias as possible before deciding. Always use it for thinking work: considering, choosing,
  devising, or proposing anything, such as designs, structures, names, approaches, algorithms, data formats,
  libraries, tools, workflows, research methods, or ideas, including when only one option seems possible
  and when the user has proposed an option.
  Not for choices the user has already made after weighing the options, or for facts that can simply be looked up.
argument-hint: "[what is being decided]"
---

# Kentou

Never decide on a single candidate. Every choice follows the same flow: generate at least three candidates, list the merits and drawbacks of each with as little bias as possible, and then choose by weighing them.

## Rules

- Generate at least three candidates for every choice, even when only one seems possible. An option that looks like the only one is usually an unexamined assumption, which is exactly when comparison matters most.
- Make the candidates meaningfully different: a different approach, structure, or trade-off, not parameter variations of one idea. When only variations come to mind, change the axis:
  - keep the current state or do nothing
  - reuse something that exists: a library, a tool, or code already in the project
  - build it with a different structure or method
  - reframe the problem so the need disappears
- Every candidate must be one a reasonable person could choose. Do not add strawmen to make a favorite look good. If a candidate is weak, state why in its drawbacks.
- When the user's proposal or the current state is an option, include it as a candidate and judge it by the same standard as the others.

## Procedure

### 1. Frame the question

- State what is being decided, the constraints, and what is out of scope.
- Write the evaluation criteria before generating candidates, so they are not tailored to a favorite afterwards. Derive them from the goal and the context, such as correctness, simplicity, consistency with the existing code, cost of changing later, performance, and maintenance burden.

### 2. Generate candidates

- List at least three candidates without evaluating them yet.
- Look up prior art, existing libraries and tools, and existing code in the project when they are relevant.

### 3. List merits and drawbacks

- Evaluate every candidate against the same criteria.
- Give each candidate its strongest case and its most serious weakness.
- Write the drawbacks of the candidate you currently lean towards first and hardest, and the merits of the ones you lean against.
- Ground each point in its concrete effect on this situation, not in a general principle or a label.
- Separate verified facts from inferences.
- Check for these sources of bias:
  - Anchoring on the first idea
  - Favoring the current state because it already exists
  - Deferring to the user's proposal
  - Preferring what is familiar

### 4. Decide

- Weigh the merits and drawbacks listed in step 3 against the criteria, and choose one candidate. Do not decide on grounds that were not in the comparison; if a new consideration comes up, add it to the comparison first.
- State why the choice beats each other candidate, what it costs, and under what condition another candidate would be better.
- When the comparison suggests a better combination, add it as a candidate and compare again.
- When candidates are close or the choice depends on the user's values, ask the user with a recommendation instead of deciding alone.

## Output

- Show the comparison as a table of candidates with their merits and drawbacks, followed by the decision and its reasons.
- Run every step for every choice, including small ones such as a single name. Scale the written output, not the thinking: a compact table with one line per candidate is enough for small choices, and the full comparison is for decisions the user must approve or that are costly to reverse.
