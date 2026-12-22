---
name: katazuke
description: >
  Design classes, modules, data, and methods by deciding where each piece of data and complexity belongs,
  based on A Philosophy of Software Design (deep modules, information hiding, pulling complexity downwards).
  Always use it for work that creates or changes code structure: initial design, prototyping, feature additions, and refactoring,
  even when the user does not mention design. Also use it when asked where something should live, how to split
  responsibilities, or what an interface should look like.
  Not for edits that leave structure untouched (value or typo fixes, rename-only, formatting) or infrastructure architecture.
argument-hint: "[change to design or target code]"
---

# Katazuke

Put every piece of data and complexity where it belongs.

- Use the same standard for initial design, prototypes, features, and refactorings.
- Scale the procedure to the change, but never skip stage 1 or the second pass.
- Write the result wherever it is needed: design doc, implementer brief, review comment, or chat.
- In non-object-oriented code, read "class" as module, type, trait, or function group.

## Principles

- **Observe before designing**: understand the surroundings before thinking about the design or the feature.
- **Design from the big picture**: place data, definitions, and responsibilities against the whole codebase, not the one module being touched.
- **Extract the hidden rules**: requests arrive as a list of features. Extract the rules beneath them:
  - data dependencies
  - separation of operation responsibilities
  - update constraints (who may change what, and when)
  - retention constraints (what must always hold while data is kept)
- **Encapsulate the rules**: the module itself owns its rules and constraints. Keep the public interface simple and the responsibility inside, never leaving it to callers.
- **Pull complexity downwards**: the module absorbs unavoidable complexity instead of pushing it to callers. See the section below.
- **Deep modules**: the interface is much simpler than what it hides. Avoid shallow classes, pass-through methods, and thin wrappers.
- **Information hiding**: each design decision (format, protocol, invariant) lives in exactly one module. Do not split code by execution order.
- **Behavior with its data**: a method belongs to the class that holds the data and invariants it uses. Tell, don't ask.
- **Single source of truth**: store each piece of information once; derive the rest.
- **Distinct layers**: adjacent layers should not expose nearly the same interface.
- **Define errors out of existence**: make special cases normal behavior where possible.
- **Abstract only for real variation**: no interfaces or extension points for imagined cases.
- **Compare candidates**: never settle a name or location without comparing candidates through the `kentou` skill.

## Pulling complexity downwards

A simple interface matters more than a simple implementation. A module has more users than authors, so complexity pushed upward is paid for at every call site.

- **Configuration**: before exposing a parameter, ask whether callers can choose a better value than the module can.
  - Prefer computing it inside, for example deriving a retry interval from observed response times.
  - If a setting is truly needed, give it a sensible default.
- **Exceptions**: mask the ones callers cannot act on, for example retrying a lost packet inside the module.
  - Still expose what callers need for their own robustness, such as a network failure. Hide what is unimportant; expose what is important.
- **Leak symptom**: conditionals, flags, defaults, and defensive checks repeated across callers mean complexity has leaked upward. Move them into the owning module.
- **Do not take it too far**: pull complexity down only when all three hold:
  1. It is closely related to the module's existing role.
  2. Absorbing it simplifies many places elsewhere.
  3. It makes the module's public interface simpler.

## Procedure

The procedure has six stages:

- The first pass (stages 3-4) is a draft: it captures how data and operations relate and outlines names, locations, and responsibilities.
- The second pass (stages 5-6) decides the actual placement and grouping. Placing operations exposes misplaced data, which a single pass cannot catch.
- In stages 3-6, choose every name and location through the `kentou` skill.

### 1. Understand the codebase and domain

Purpose: build the big-picture map that every later placement is judged against.

This is the most important stage. Do not jump into designing or adding the feature.

- Observe first, without forming a design. Hold off on solutions until the surroundings are understood.
- Do this every time, even for a small change, and spend real effort on it.
- Move to stage 2 only when you can explain how the surrounding code works and why it is shaped that way.
- Learn the domain: its concepts, terms, and the rules the business or problem imposes.
- Learn the design philosophy: the architecture, layering, and conventions the codebase already follows.
- Map where related data is defined and held, how responsibilities are split across modules, and how data flows between them.
- Read callers and neighboring modules as well as the target module.

### 2. List operations

Purpose: confirm the functional requirements before any structure exists.

- Conceptually list which operations would realize the requested behavior.

### 3. First pass: data (draft)

Purpose: identify the state the design must hold, with nothing missing or duplicated.

- List the variables that must be held as state for those operations.
- Cover them exhaustively without overlap.
- Roughly decide names and locations.

### 4. First pass: operations (draft)

Purpose: reveal which operations depend on which data, and sketch where complexity is absorbed.

- For each group of data, decide which class gets each method.
- Choose placements that pull complexity downwards, away from callers.

### 5. Second pass: data (decide)

Purpose: fix data placement and constraints using the dependencies found in stage 4.

- Check each piece of data's location, name, and read/write owner against those dependencies.
- Put each update and retention constraint inside the class that owns the data, so no caller can break it.
- Misplacement signs: an operation reaching into another class's state, or two classes writing the same value.
- Ignore how existing code currently uses the data. Propose out-of-scope moves instead of applying them.

### 6. Second pass: operations (decide)

Purpose: fix where each operation lives, following from the final data structure.

- Settle where each operation hangs and what it is called.
- If something still wants to move, repeat stages 5-6.

## Interfaces

- Write the public signatures each class offers: names, parameters, return values, and errors.
- A caller must be able to use each interface correctly without knowing the implementation.
- Reduce parameters and flags by pulling decisions into the module.
- Keep queries and state changes easy to tell apart.
- Design it more than once: compare meaningfully different interfaces through the `kentou` skill, judging simplicity, leakage, and resilience to change.

## Red flags

Fix these in the design. If a fix moves data, return to stage 5.

- Shallow modules, pass-through methods, thin wrappers
- Information leakage across modules
- Feature envy: an operation that mostly uses another class's data
- Boolean mode parameters
- Conditionals, flags, or defensive checks repeated across callers
- God classes
- Speculative abstractions

## Output

Write only what the reader needs:

- Ownership map: each class, what it holds, what it does
- Extracted rules and constraints, and the class that enforces each
- Interfaces and their contracts
- Complexity pulled down, and what callers no longer need to know
- Rejected alternatives and why
- Open questions
- For an implementer subagent, also the goal, constraints, and what not to change

## Boundaries

- Within an implementation task, settle the design first, then implement. Otherwise, do not edit code unless asked.
- Stay within the requested scope. Mention wider problems without redesigning them.
- Check the code before asking. Ask the user only about decisions that are theirs.
- Justify each choice by its concrete effect on this code, not by naming a principle.
