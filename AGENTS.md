# AGENTS.md

## Repository overview

This is a **documentation-only repository** containing 46 Markdown files in `docs/` that mirror the [Optimizely CMS developer documentation](https://docs.developers.optimizely.com/content-management-system/). There is no application source code, no build system, and no runnable services.

## Cursor Cloud specific instructions

- **Lint**: `markdownlint-cli2 "docs/**/*.md"` — runs markdown linting across all doc files. The existing docs have ~1474 pre-existing lint issues (line length, bare URLs, missing code-fence languages, etc.), so a non-zero exit code is expected on the current content.
- **Preview**: `grip docs/<filename>.md 0.0.0.0:6419` — starts a GitHub-styled Markdown preview server on port 6419. Grip serves one file at a time; specify the file path as the first argument. Stop with Ctrl-C and restart to switch files.
- **No tests**: There are no automated tests in this repository.
- **No build**: There is no build step. The repository is purely static Markdown.
- **No services**: There are no backend services, databases, or external dependencies to run.
