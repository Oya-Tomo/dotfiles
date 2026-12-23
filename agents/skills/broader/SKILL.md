---
name: broader
description: >
  Step back from one or more problems before fixing them: list the stopgap fixes first, set them aside,
  survey the problems, the surrounding design, and the history of earlier fixes together, and look for a root improvement.
  Always use it whenever a problem surfaces during any work, such as a bug, a failing check, an unexpected behavior,
  a review finding, or a design change that does not fit, whether there is one problem or several.
  Not for problems the user has already decided how to handle after seeing this analysis.
argument-hint: "[problem or problems]"
---

# Broader

Do not fix the problem in front of you before seeing the whole picture. A single problem is often the side effect of an earlier ad hoc fix, and a fix aimed only at the symptom adds the next one.

## Procedure

### 1. Collect the problems

- List every problem currently known in this work, not only the latest one: the symptom, where it appears, and the evidence.
- Separate observed facts from guesses about the cause.

### 2. List stopgap fixes

- For each problem, list the quick fixes that would make the symptom go away, such as a special case, a flag, a retry, a default value, a guard, or a workaround in the caller.
- Write them down so they stop occupying your attention. Do not apply any of them.

### 3. Set the stopgaps aside

- Put the stopgaps out of consideration until step 6. Do not let them shape the survey that follows.

### 4. Survey the whole

Look at the problems together with their surroundings and history:

- **Common cause**: do several problems trace back to the same assumption, data, or module?
- **History**: read the history of the affected code with `git log` and `git blame`. Look for earlier special cases, flags, workarounds, `TODO` and `HACK` notes, and fixes whose side effects produced the current problem.
- **Broken assumption**: which design assumption no longer holds, and since when?
- **Ownership**: is the responsibility, data, or rule in the module that should own it? Repeated checks and special cases across callers mean it leaked out of its owner.
- **Why chain**: ask why the problem happens repeatedly until the answer is a design, ownership, or requirement decision rather than a line of code.
- **Stopgap effect**: would each stopgap from step 2 add another layer of the same kind of patch?

### 5. Find root improvements

- Work out improvements that remove the cause found in step 4, including removing earlier patches that the improvement makes unnecessary.
- Generate and compare them through the `kentou` skill.

### 6. Decide

- Bring the stopgaps back and compare them with the root improvements on the same criteria. Include as criteria whether a fix adds special cases, whether it removes the cause, and whether it leaves existing patches in place.
- Choose the root improvement. This is the default, and it does not need the user's confirmation, even when it reaches beyond the code originally requested.
- Apply a stopgap only when it is truly necessary: the symptom needs immediate relief before the root improvement can land, or the cause lies outside what can be changed, such as an external service or an upstream dependency. Then state why in the report, mark it as a stopgap, and record the root improvement as follow-up work, such as an issue.

## Output

Report, scaled to the size of the problem:

- The problems and the stopgaps considered
- What the survey found: common causes, earlier patches involved, and the broken assumption
- The root improvement chosen, the candidates compared, and the reasons
- Any stopgap applied, with its follow-up
