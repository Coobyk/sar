# 06 — User flows

Evidence: `spec/assets/screenshots/cli-baseline.txt` (original) and
`spec/assets/screenshots/cli-port.txt` (port). Reproduce with
`spec/assets/capture.sh <binary>`.

## Flow 1 — List tasks

1. User creates `spec/assets/fixtures/basic/sarc`.
2. Runs `sar` in that directory.
3. Expect:

```text
• build
• clean
• test
```

Exit code `0`.

## Flow 2 — Run a task

1. In the same directory, runs `sar build`.
2. The task's command lines run through `/bin/sh -c`.
3. Expect child output `building\ndone\n`, exit code `0`.

## Flow 3 — Inline command and continuation lines

1. `spec/assets/fixtures/comments/sarc` contains:
   ```text
   build: echo inline-build
   	 echo indented-second-line
   	echo tabbed-line
   ```
2. `sar build` prints `inline-build`, `indented-second-line`, `tabbed-line`.
3. Listing prints `• build` and `• install ` (the latter has a trailing space because
   the header is `install :`).

## Flow 4 — Unknown task

1. `sar nope` in a directory with tasks.
2. Prints `no such task found` to stdout, exit code `1`.

## Flow 5 — Missing `sarc`

1. `sar` in a directory with no `sarc`.
2. Prints `no sarc file found` to stdout, exit code `1`.

## Flow 6 — Missing `sarc` wins over task name

1. `sar anything` without `sarc`.
2. Prints `no sarc file found`, exit code `1` (the file is read before lookup).

## Flow 7 — Duplicate names

1. `spec/assets/fixtures/dup/sarc` defines `build` twice.
2. `sar` lists `• build` twice; `sar build` runs the first command only.

## Flow 8 — Task failures

1. `spec/assets/fixtures/fail/sarc` has `fail1:` (exit 1) and `fail3:` (exit 3).
2. Output passes through; the port exits `1` and `3` respectively (original exits
   `0` due to the wait-status truncation described in [05-interfaces.md](05-interfaces.md)).
3. A task killed by `kill -9` exits `137` in the port (`9` in the original).
