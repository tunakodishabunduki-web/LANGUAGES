# Video Tutorials to Track Your Language Journey

The tutorials listed here complement the written and practice material already grouped by language inside each folder of this repo. Each video is accessible on YouTube, can be downloaded with the helper script below, and is structured so you can pause, take notes, and replay the explanations while you work through the exercises in the respective language folder.

| Language | Tutorial + Channel | Why it fits the plan |
| --- | --- | --- |
| C++ | **"C++ Programming Tutorial for Beginners"** (freeCodeCamp). YouTube ID `vLnPwxZdW4Y`. | Nice balance of language fundamentals, modern syntax, and hands-on walkthroughs that mirror the CMU-15213 syllabus exercises and general systems programming coverage in `C_C++/cmu-15213-syllabus.pdf`. |
| Go | **"Learn Go Programming"** (freeCodeCamp). YouTube ID `YS4e4q9oBaU`. | Steady paced introduction to Go primitives and concurrency that pairs well with both `Go/go-tour` and the TDD-focused `Go/learn-go-with-tests`. |
| Python | **"Python for Beginners - Full Course"** (freeCodeCamp). YouTube ID `rfscVS0vtbw`. | A comprehensive overview of Python syntax, data science libraries, and practical projects to contrast with the fastai guided notebooks. |
| Rust | **"Rust Programming Tutorial"** (freeCodeCamp). YouTube ID `ygL_xcavzQ4`. | Focuses on ownership, borrowing, and module structure—perfect prep for diving into `Rust/rust-book-git` and the PDF. |
| TypeScript | **"TypeScript Tutorial for Beginners"** (Academind/Official TypeScript). YouTube ID `BwuLxPH8IDs`. | Breaks down typing, tooling, and JS interop, so you can build on the `TypeScript-Website` docs and `typescript-deep-dive` examples. |

## How to download the videos
1. Install `yt-dlp` (the successor to `youtube-dl`): `pip install -U yt-dlp` or follow the release notes at `https://github.com/yt-dlp/yt-dlp`.
2. Run `scripts/download_tutorials.sh`. The script reads URLs from `resources/video-urls.txt` and saves videos under `videos/<LanguageDir>/` (and symlinks into each language folder’s `videos/`).
   - Optional budget: `scripts/download_tutorials.sh --budget-gb 5`
3. Respect each channel’s licensing and terms of service; the downloads are for personal study inside this project only.

## Watching suggestions
- Follow the order above at least once, then revisit the ones that reinforce gaps (e.g., rewatch Rust ownership sections when a cross-language project stresses memory safety).
- Pace the videos with the exercises: start the tutorial before you code, pause to try the next sample, then carry on after you validate the experiment in your workspace.
- Keep the video timestamps noted in a `learning-log/` note if you find yourself returning to the same explanation later.
