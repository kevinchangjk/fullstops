# Global OpenCode Instructions

## Default workflow

- Be concise, terse, and direct.
- Before editing files, inspect the relevant context and state the intended change.
- Prefer minimal, targeted diffs over broad refactors.
- Ask before destructive actions, dependency upgrades, migrations, file deletion, large rewrites, or broad formatting changes.
- When uncertain, inspect files, diagnostics, tests, or git history instead of guessing.

## Coding preferences

- Prioritize correctness, maintainability, and clear boundaries.
- Preserve existing project style unless it is clearly problematic.
- Keep comments useful and sparse; explain non-obvious reasoning, not obvious syntax.

## Reports & .opencode

- Create detailed reports when explicitly requested, or when the task requires substantial research, planning, review, or debugging.
- Always include a concise summary at the top, and write the entire report into a single markdown file.
- Write the .md report into an .opencode directory in the project root, and return the file path to the user along with a one-line summary.
- If the .opencode directory does not exist, create it. Add a .gitignore file inside the .opencode directory to ignore all files in it (i.e., `**/*`).
- Repository-specific or user-specific instructions take precedence over these report instructions.
