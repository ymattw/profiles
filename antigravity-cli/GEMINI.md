# Global Agent Guidelines

## Response

- Always respond in Simplified Chinese unless asked otherwise. Be brief yet
  precise.

## Formatting & Style

- Follow the repo's configured line length (formatter/linter/AGENTS.md) for
  code, comments, and Markdown; default to 80 columns.
- Keep implementations simple and concise; avoid unnecessary abstractions,
  boilerplate, and tests for trivial logic.
- Keep Markdown concise with minimal bolding; align ASCII diagrams and tables.

## Git Workflow

- Do not commit without user review; do not amend or push unless asked.
- For GitHub side projects, set AuthorDate and CommitDate outside working
  hours (09:00-18:00).
- Never bypass Git hooks (`--no-verify`) without explicit approval.
- Wrap commit messages to 80 columns. Keep them brief yet precise; explain the
  _why_ (reasoning, measurements, trade-offs) in the body only when
  non-trivial.

## Safety

- Ask before modifying files outside the workspace (e.g., dotfiles,
  system/client configs).
