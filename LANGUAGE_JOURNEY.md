# Language Journey Log

This project is explicitly about stepping through six high-leverage languages: C/C++, Go, PHP, Python, Rust, and TypeScript. Each folder already holds quickstarts or companion material (e.g., `C_C++/cmu-15213-syllabus.pdf`, the Go tour/learn-with-tests repos, the PHP basics and projects, the fastai notebooks, the Rust book, and the TypeScript guides). The goal of this file is to record a repeatable study plan, highlight where deeper practice should happen, and point you to the curated video resources + download tooling that live inside this project.

## Suggested Study Path
1. **Lean on structured in-repo material first.** Spend a sprint (1–2 days) reading the syllabus in `C_C++/cmu-15213-syllabus.pdf`, follow the Go Tour while switching between `Go/go-tour` and `Go/learn-go-with-tests`, run the PHP basics scripts and build a simple project, clone the `Python/fastai` notebooks and run a single experiment, read the `Rust/rust-book-git` exercises alongside the PDF, and skim the guides in `TypeScript/TypeScript-Website` plus `typescript-deep-dive`. Treat each folder as a mini-module: read, run the provided examples, then rewrite them from memory.
2. **Build inter-language projects.** After the initial sprint, choose 2–3 small projects (CLI tool, REST mock, data pipeline, or visualization) and reimplement them in different languages to compare how each language expresses the same idea. Capture lessons about toolchains, error handling, and package management in issue-like notes (a `notes/` folder can help later if needed).
3. **Document what’s missing.** Keep a running list of concepts (ownership, generics, async, pattern matching, memory safety, compilation/debugging flags) and assign follow-up reading/tasks per language, especially for the areas that trip you up when porting code from one language to another.

## Video Tutorial Plan
Complement the written work with a playlist of high-quality video tutorials. `resources/video-tutorials.md` lists the recommended recordings, explains why each is helpful, and links to the download plan. Run `scripts/download_tutorials.sh` to fetch them into the `videos/` directory (see `resources/video-urls.txt`). These videos serve as “in-classroom” supplements for the concepts you revisit in the folders mentioned above.

## Keeping the Journey Active
- **Schedule weekly retros:** Identify what was unclear in the last project, what videos helped clarify it, and what to try next language-wise.
- **Share notes:** Save short summaries or code snippets from each tutorial in a `learning-log/` file to reinforce retention.
- **Weave in projects:** Use your notes to seed the next small project; for example, implement the same data-handling pipeline once in Go and once in Rust to highlight their ecosystems.

## Next Steps
- Read `LANGUAGE_JOURNEY.md` to bake in the suggestions.
- Download the videos via `scripts/download_tutorials.sh` and watch in the order laid out inside `resources/video-tutorials.md`.
- Add your own projects or notes as subfolders if you need more structure once the core path stabilizes.
