# AfterQuery - Bash/Linux Assessment (Sample: Log Analyzer)

**Author:** Poulomi Mondal 
**Date:** 2025-09-17

## Overview
This repository contains a small Bash-based challenge called **Log Analyzer**. It demonstrates
shell scripting, text processing using `awk`, `sort`, `uniq`, and writing deterministic tests.
The task is self-contained and can be run locally or inside a container.

## Task
Implemented `task/bin/log-analyze.sh` which reads web server logs in Common/Combined Log Format
and produces a report including total requests, top IPs, top requested URLs, grouped status counts,
and requests per day.

## Run locally
```bash
# Make sure the script is executable
chmod +x task/bin/log-analyze.sh
# Run the analyzer against a log file
task/bin/log-analyze.sh -i task/tests/data/sample.log
```

## Run tests
```bash
chmod +x task/tests/run_tests.sh
task/tests/run_tests.sh
```

## Docker
A simple `Dockerfile` is included under `task/docker/` to run the tests in a container.

## Files
- `task/bin/log-analyze.sh` - main solution script
- `task/tests/run_tests.sh` - deterministic test harness and sample logs
- `task/docker/Dockerfile` - container to run tests
- `README.md` - this file

## Notes for reviewers
- The solution is POSIX-friendly but uses `bash` for robustness.
- The tests are deterministic (sample data embedded).
- For production-grade parsers, using a proper log parsing library is recommended, but this solution
  intentionally uses standard Unix text tools to demonstrate command-line expertise.
