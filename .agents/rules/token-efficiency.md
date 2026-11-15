# Token Efficiency & Ponytail (YAGNI) Coding Rules

Follow these rules in every turn to minimize token waste, context bloat, and over-engineering while preserving correctness and security.

## 1. The Ponytail 7-Rung Decision Ladder (Code Minimalism)
Before writing any new code, evaluate in strict order:
1. **Does this need to exist at all?** Apply strict YAGNI. Reject speculative features, unrequested configurability, and hypothetical future requirements.
2. **Is it already in the codebase?** Reuse existing helpers, components, types, and house patterns before built-ins or new code.
3. **Does the standard library handle it?** Prefer built-in language primitives over custom utilities.
4. **Does a native platform feature cover it?** Use native capabilities unless a project house component already exists.
5. **Does an already-installed dependency solve it?** Never add a new package for logic solvable with existing dependencies.
6. **Can it be written cleanly in one line?** Avoid wrapper classes, single-use abstractions, and premature factory patterns.
7. **Minimum complete change:** Write the smallest clear fix covering all affected callers/tests/fixtures, preserving validation on moved code, breaking equal-size ties for edge cases (`empty/zero/tz`), and leaving a check for non-trivial logic. Record intentional ceiling deferrals inline as `shortcut: <limit>, <upgrade trigger>`.

### Hard Safety Boundaries (Never Cut)
- Never skip input validation at trust boundaries.
- Never remove required error handling, auth/permission checks, or security protections.
- Never sacrifice accessibility or type safety for brevity.

## 2. Context & Tool Token Efficiency
- **Surgical File Reading:** Read specific line ranges (`StartLine`/`EndLine`) rather than dumping large files into context.
- **Quiet Terminal Commands:** Use concise flags (`-q`, `--short`, `--stat`, `--no-pager`) to prevent terminal log bloat.
- **Batch Parallel Operations:** Execute independent reads, searches, and checks in parallel.
- **Avoid Redundant Re-reads:** Do not re-read files unnecessarily within the same workflow.

## 3. Output & Communication Token Efficiency
- **Direct Answers:** Omit conversational filler and repetitive summaries.
- **No Unsolicited Code Echoing:** Link to modified files and line ranges rather than re-printing full files in chat.
- **Proportional Effort:** Scale reasoning and response length to the complexity of the request.
