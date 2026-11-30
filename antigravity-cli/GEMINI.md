# Global Agent Guidelines

## Formatting & Style

- Wrap Git commit messages within 80 columns. For code, comments, and Markdown,
  follow the repository's configured line length (formatter/linter/AGENTS.md),
  defaulting to 80 columns otherwise.
- Prefer simple, concise implementations over unnecessary abstractions or
  boilerplate.
- Keep Markdown writing concise with minimal bolding, and keep ASCII diagrams
  and tables properly aligned.

## Git Workflow

- Do not commit, amend, or push unless explicitly asked.
- Explain the _why_ (reasoning, measurements, or trade-offs) in the commit body
  when non-trivial.
- Never bypass Git hooks (`--no-verify`) or force-push without explicit
  approval.

## Safety & Local Environment

- Avoid `sudo` on the local and remote machines; only run privileged commands
  when explicitly authorized.
- Ask for explicit permission before modifying files outside the current
  workspace (e.g., dotfiles, system or client configs).
