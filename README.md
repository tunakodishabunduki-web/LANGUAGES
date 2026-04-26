# LANGUAGES (your learning + portfolio workspace)

This repo is a **practice workspace** for becoming employable/pro-level across a few high-leverage languages:
**C/C++**, **Go**, **Python**, **Rust**, **TypeScript** (and optionally **Solidity**).

Most subfolders contain *reference material* (books/tutorial repos). To level up fast (and make this repo readable),
pair that reading with small, repeatable projects and consistent tooling.

## Start here (beginner-friendly order)
1. Read `LANGUAGE_JOURNEY.md` (the overall plan).
2. Run `scripts/check_env.sh` to see what is already installed on your machine.
3. Run `scripts/setup_tools.sh` to install local dev tools (Python + Node) used by the new `projects/` folder.
4. Pick one project from `projects/` and implement it in 2 languages before starting the next one.

## Repo layout (what to use vs. what to skim)
- `LANGUAGE_JOURNEY.md`: your study plan + rhythm.
- `C_C++/`, `Go/`, `Python/`, `Rust/`, `TypeScript/`: reference material (read/skim) + videos.
- `*/projects.md`: real-world projects per language (build these).
- `projects/`: small, portfolio-ready projects with a clear spec and checklist (build these).
- `learning-log/`: short daily/weekly notes (what you learned + what confused you).
- `scripts/`: setup and helper scripts.
- `career/`: portfolio + interview material.

## What makes you “pro” (and higher paid)
Build the habits employers pay for:
- Write tests + readable docs for every project.
- Use a formatter + linter so your code stays consistent.
- Track work in small steps (checklists, TODOs, small commits).
- Ship projects that demonstrate fundamentals: CLI, HTTP, DB, concurrency, performance, deployment.

## Quick commands
- Check what tools are installed: `./scripts/check_env.sh`
- Install local dev tools (Python + Node): `./scripts/setup_tools.sh`
- Put repo-local tools on PATH: `source tools/env.sh`
- Download tutorials (needs `yt-dlp`): `./scripts/download_tutorials.sh`

More tooling notes: `tools/TOOLS.md`
