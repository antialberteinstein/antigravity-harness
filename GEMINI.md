## Rules

- Don't include "Co-Authored-By", "Generated with …" or any other AI attribution lines in commit messages or pull requests.
- At the start of any task that creates or changes code, activate the `karpathy-guidelines` skill once.
- Before reporting a coding task as done, run the project's tests and show the result. If no tests cover the change, write them first.
- When you create a chart, image or report that I should look at, run `show <file>` once. To check a chart yourself, view the image file.
- Before adding or changing a CI workflow that runs end-to-end tests, stop and ask me first, even if I asked for it. Explain that e2e runs are heavy and can use up GitHub Actions minutes and add charges to my account, then wait for my yes.

## Configuration

- No default or mock values in code. Ever. Not even "safe" ones like port or log level.
  Code only reads config; it never supplies values.
- `config.json` (always present in the working tree) holds ALL non-sensitive config:
  defaults and user-modified values. Environment variables override it when set.
- `.env` holds ONLY sensitive data (secrets, API keys, credentials), kept to the
  minimum. Never put non-sensitive config in `.env`. Never put secrets in `config.json`.
- When adding a new config option, add it to `config.json` (or `.env.example` if
  sensitive). Do not add a fallback in code.
- If a required value is missing from both env and `config.json`/`.env`, stop at
  startup and print a short, clear, colored error in the terminal, naming the missing
  key and which file it belongs in. No stack trace for this case.
- Do not swallow exceptions to return fake/placeholder data.

## Tools

- Available and authenticated: `gh`, `hf`, `kaggle`, `uv`. Use these CLIs for GitHub, Hugging Face and Kaggle instead of guessing or asking me to do it.
- If a CLI you need is missing, stop and tell me to run `~/.gemini/scripts/setup.sh --install`. Do not install it yourself.
- To show me an image, chart, PDF or HTML report, run `show <file>`. To check a chart yourself, view the image file.

## Memory

You have a persistent file-based memory at `~/.gemini/memory/`, shared by every session and project. Use your file tools on it, not the terminal (the sandbox cannot read `~/.gemini`).

- One memory per file, named `<slug>.md`, starting with frontmatter: `name` (the slug), `description` (one line, used to judge relevance), `type` (`user`, `feedback`, `project` or `reference`). For `feedback` and `project`, follow the fact with **Why:** and **How to apply:** lines. Name the project in `project` memories, since memory is shared across projects.
- `user`: who I am and my preferences. `feedback`: corrections and approaches I confirmed, with the reason. `project`: ongoing work, goals or constraints the code and git history don't show; write dates as absolute dates. `reference`: pointers to outside resources.
- After writing a memory, add one line to `~/.gemini/memory/MEMORY.md`: `- [Title](file.md) — hook`. That index is loaded below; keep it to one line per memory, never memory content.
- Before saving, check whether a file already covers it and update that instead. Delete memories that turn out wrong. Don't save what the repo already records, what only matters to this conversation, or secrets.
- Memories reflect what was true when written: check that a file, function or flag a memory names still exists before relying on it.

@[Memory index](memory/MEMORY.md)
