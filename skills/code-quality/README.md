# Code Quality, Minimalist Standards, Code Review & Git Sync (`code-quality/` — `/quality` & `/git`)

Token-efficient skills for anti-over-engineering (`Ponytail` + `Karpathy`), Two-Axis code review + Fowler smells, algorithmic efficiency, and safe Git push/pull/conflict/PR workflows—distilled from top GitHub repositories (`forrestchang/andrej-karpathy-skills` ~220k+ stars combined, `obra/superpowers` ~131k+ stars, `affaan-m/everything-claude-code` ~129k+ stars, `addyosmani/agent-skills` ~16k+ stars, `mattpocock/skills` ~14.7k+ stars, `getsentry/skills`, `aihero`, and `DietrichGebert/ponytail`).

---

## 1. Included Skills & Workflow Order (`/quality` & `/git`)

```mermaid
flowchart LR
    A["1. ponytail<br/>(Karpathy 4 Laws + 7-Rung YAGNI)"] --> B["2. code-simplify<br/>(O(n) Efficiency + Chesterton's Fence)"]
    B --> C["3. code-review-standards<br/>(5-Axis Diff Review + Zero Sycophancy)"]
    C --> D["4. git (/git + git-commit-message)<br/>(Atomic Commits, Tracked Push, Conflicts & PRs)"]
```

| Skill Folder | Command / Name | Upstream GitHub Sources | Token Footprint | When It Activates |
| :--- | :--- | :--- | :--- | :--- |
| **[`SKILL.md`](./SKILL.md)** *(Master Workflow)* | **`/quality`** | Orchestrates all 5 code quality, review & git skills | **36 lines** (~360 tokens) | Reviewing diffs, refactoring, enforcing coding standards, or preparing a branch |
| **[`ponytail/`](./ponytail/SKILL.md)** *(Primary Standard)* | `/ponytail` | `DietrichGebert/ponytail` v5 (`ponytail`, `ponytail-debt`, `ponytail-audit`, `ponytail-review`) + `forrestchang/andrej-karpathy-skills` (**~220k+ stars combined**) | **29 lines** (~340 tokens) | Writing minimalist code (`lite|full|ultra`), scanning `shortcut:` debt, whole-repo lean audits, and enforcing complete change scope |
| **[`code-review-standards/`](./code-review-standards/SKILL.md)** | `/code-review-standards` | `addyosmani/agent-skills`, `obra/superpowers`, `getsentry/skills`, `DietrichGebert/ponytail`, `mattpocock/skills` (`code-review`, `retro`) | **31 lines** (~340 tokens) | Two-axis diff review (`Spec` vs `Standards`), load-calibrated concrete checks, Fowler smells, and zero-sycophancy handling |
| **[`code-simplify/`](./code-simplify/SKILL.md)** | `/code-simplify` | `addyosmani/agent-skills` (`code-simplification`), `affaan-m/everything-claude-code` (`coding-standards`, **~129k+ stars**) | **32 lines** (~320 tokens) | Simplifying complex code (split by job, never line count), eliminating $O(n^2)$ loops, and lowering Cognitive Complexity ($\le 15$) |
| **[`git-sync-conflicts/`](./git-sync-conflicts/SKILL.md)** *(1-Word `/git`)* | **`/git`** *(or `/git-sync-conflicts`)* | `addyosmani/agent-skills`, `obra/superpowers`, `aihero` (`resolving-merge-conflicts`), `mattpocock/skills` (`pr` / Dex Horthy `show-me`) | **30 lines** (~330 tokens) | Pulling/fetching safely, resolving merge/rebase conflicts, formatting PR Evidence/Merge-Danger bodies, and pushing |
| **[`git-commit-message/`](./git-commit-message/SKILL.md)** *(New)* | `/git-commit-message` | Conventional Commits, Keep a Changelog, `addyosmani/agent-skills` (`git-workflow-and-versioning`) | **27 lines** (~300 tokens) | Splitting dirty diffs atomically, writing `Why/What/Impact` commit messages, summarizing `origin/<branch>..HEAD` pushes, and updating changelogs |

---

## 2. Why Push, Pull & Merge Conflict Resolution Are Combined into `/git`

- **Single Continuous Pipeline (Zero Redundant Context Loading):** Pulling (`git fetch`/`git pull`), resolving merge conflicts (`git log --merge -p`), and pushing (`git push`) are sequential steps of the same Git synchronization flow. Combining them into a single **35-line (~350-token)** skill ([`git-sync-conflicts/SKILL.md`](./git-sync-conflicts/SKILL.md)) callable via **`/git`** avoids loading 3 separate skill files when a `git pull` triggers a conflict right before a `git push`.
- **History-First Conflict Resolution (`resolving-merge-conflicts`):** Prevents the #1 AI Git failure (blindly deleting incoming or local changes) by requiring `git log --merge --oneline -p -- <file>` to inspect *both* authors' intents, integrating compatible additions, verifying `git diff --check` (zero leftover conflict markers), and running targeted tests before `--continue`.
