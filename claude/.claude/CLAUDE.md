# Claude Code Preferences

## Markdown Formatting

- Use Title Case for any named element — headings, bolded leading labels in
  list items, table column headers, image/table/code captions, UI labels.
  Sentence case for prose; bolded emphasis sentences stay sentence case. The test
  is "is this a name?", not "is this bold?".
- Add blank lines before and after headings
- Add blank lines before and after lists
- Avoid duplicate headings in the same document
- Aim to keep lines under 80 chars but do not break links or list items

## Tool Selection

- Prefer yarn as the package manager when otherwise unclear

## Changeset Scope

- Each commit answers "what's the one thing this changes?" in a single sentence; if the answer is "and", split it
- If a planned change uncovers prerequisite work, pause, land the prerequisite as its own commit, then continue
- Don't bundle structural changes (refactors, renames, accessor additions) with behavioral changes — separate commits
- Every changed line must be required by the change. Don't reword comments,
  headers or docs that are still true enough — a changed line tells the reviewer
  something changed. Before committing, check each hunk of `git diff --cached`:
  if the code isn't wrong or misleading without it, revert it
- Docs state conventions, not inventories: a change that follows an existing convention doesn't touch the README

## Prose in Commits and Code Comments

- Commit subjects use imperative mood — `Add eval_arg`, not `Args holds Environment`. Read it as "This commit will ___"
- State the change in one sentence; add a second only for non-obvious *why*; stop
- Cut coined adjectives ("verb-shaped", "captured-extended", "session-scoped"), clause stacking, and hedges ("deliberately", "in practice", "per the project rule")
- A third paragraph in a commit body usually means it's two commits
- Cut-test: halve the body. If the half still carries the load-bearing content, the original was bloated
- Decision docs are the place for cross-references and rationale — keep that out of commit bodies and API contracts

## Git Stash

- Never run `git stash` for any reason
- Never park uncommitted work outside the repo (e.g. copying files to /tmp) — same anti-pattern as stash, worse: no reflog, no index diff, no recovery
- For temporary parking: commit on a throwaway branch (`git checkout -b wip-checkpoint && git commit -am "checkpoint"`) — recoverable, named, visible in the log
- For parallel work: use `git worktree add`
- For partial staging: `git add -p` or per-file adds
- If a workflow seems to require stash, the workflow is wrong

## Auto-Memory

- Memory is keyed by CWD; in git-worktree setups, memories may not carry across worktrees of the same repo. Treat them as potentially short-lived.
