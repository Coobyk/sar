# 01 — Overview

## Problem

Developers need a tiny, zero-configuration way to name and run repeated shell tasks
in a project directory. SAR ("Simple Ass Runner") provides that: it reads a
Makefile-like `sarc` file from the current directory and runs one named task.

## Target users

- Developers who want named shell commands without Make's dependency graph,
  variables, or build semantics.
- Scripts and CI steps that already have a `sarc` file.

## Main capabilities

1. Print the list of task names in `sarc` when called with no arguments.
2. Run a named task in a fresh shell (`/bin/sh -c`) with inherited stdin, stdout,
   and stderr.
3. Parse Makefile-style task headers (`name:`) with tab- or space-indented
   continuation lines and inline commands after the colon.
4. Report missing `sarc` files and unknown task names with the original messages
   and exit statuses.

## Goals

- Preserve observable CLI behavior and the `sarc` file format.
- Reimplement idiomatically in Blood with a small, tested codebase.
- Remove the legacy C implementation and build files.

## Explicit non-goals

- Task dependencies, variables, includes, or incremental build logic.
- Parallel execution or output multiplexing.
- Parsing Make syntax beyond the simple rules in [04-data-and-formats.md](04-data-and-formats.md).
- Windows-specific shell behavior (the original uses `system()`, i.e. a POSIX shell).

## Observability

There is no UI. User-facing behavior is entirely CLI output, exit status, and the
child process's inherited I/O. CLI transcripts under
`spec/assets/screenshots/` are the baseline evidence.
