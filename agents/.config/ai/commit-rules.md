# Git Commit Rules

When creating any Git commit:

1. **Follow the repository's commit convention first**: check recent history (`git log -n 10 --oneline`) and any repo guidelines (`CONTRIBUTING.md`, `commitlint`, repo-local `AGENTS.md`/`CLAUDE.md`) for prefixes, scopes, or ticket formats (e.g. Conventional Commits).
2. **Keep the message to one short, descriptive subject line (≤ 72 chars)**: write it clearly enough that the full intent is readable without expanding the commit. Do **not** add a multi-line or bulleted body unless the repository's convention requires one or the user explicitly asks for details.
3. **Always add the `Assisted-by: AI` trailer**: place `Assisted-by: AI` after a blank line (or in the existing trailer block alongside repo trailers like `Signed-off-by:` or `Fixes: #123`). Do **not** add vendor-specific attribution lines (`Co-authored-by:` for AI tools, `Generated with ...`, `Made-with:`, `Claude-Session:`).
4. **Never bypass hooks**: do not pass `--no-verify` / `-n` to `git commit`.
