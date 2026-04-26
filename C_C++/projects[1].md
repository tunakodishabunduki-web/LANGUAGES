# C/C++ Projects (Real-World, Step-by-Step)

This file replaces toy projects with systems-style work that builds real skill:
debugging, performance, memory safety, and networking.

## Project standards (do this every time)
- `README.md`: goal, spec, examples, build/run commands
- Tests: at least a small test harness; prefer deterministic tests
- Debugging: use `gdb`; add clear error messages
- Memory: avoid leaks; use sanitizers/valgrind when available

## L1 (CLI + IO)
1) `hello-cli`
- Ship: args parsing, `--help`, exit codes

2) `wordcount`
- Ship: stdin/file, flags, tricky whitespace tests

3) `file-copier`
- Ship: copy bytes exactly; buffered IO; good errors

4) `grep-lite`
- Ship: stream file scanning; case-insensitive option; large file safe

5) `csv-parser`
- Ship: correct CSV quoting rules with a test suite

## L2 (Data structures + correctness)
6) `hashmap`
- Ship: put/get/del + resizing; benchmark at different load factors

7) `lru-cache`
- Ship: LRU cache; tests; micro-benchmarks

8) `thread-pool`
- Ship: bounded queue + worker threads + graceful shutdown

9) `json-parser-subset`
- Ship: recursive descent parser for a JSON subset; round-trip tests

10) `tcp-echo-server`
- Ship: multi-client echo server with timeouts and clean shutdown

## L3 (Professional systems)
11) `http-server-min`
- Ship: `GET /health`, `POST /echo`; correct headers/status codes

12) `http-proxy`
- Ship: forward requests + cache + logging + timeouts

13) `mini-shell`
- Ship: fork/exec, pipes, redirects; correct exit codes/signals

14) `allocator-toy`
- Ship: a toy malloc/free on a simulated heap; stress tests you write

15) `perf-and-debug-capstone`
- Ship: profile a slow program, reduce allocations, document results
