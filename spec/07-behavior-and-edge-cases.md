# 07 — Behavior and edge cases

## Parsing rules (preserve exactly)

| Case | Behavior |
| --- | --- |
| Empty line | Ignored; does not end the task |
| Line starting with `#` at column 0 | Ignored, even between continuation lines |
| Indented `#` line (`\t# ...`) | Treated as a continuation command line (a shell comment) |
| Line with no `:` at column 0 | Ignored |
| Leading whitespace line before any task | Parsed as a task header (looks for a colon) |
| Continuation line removes exactly one leading byte | `\t\tfoo` → `\tfoo\n` |
| Inline command retains text after the colon verbatim | `build: echo hi` → `" echo hi\n"` |
| Task name retains trailing whitespace | `install :` → name `"install "` |
| Colon with nothing after it | Task has empty command; running it runs `sh -c ""` and exits 0 |
| Multiple colons | Only the first colon splits name and command; rest stays in the command |
| Duplicate names | Listed twice; first match executes |
| CRLF line endings | Trailing `\r` is stripped before parsing |
| Extra CLI arguments | Ignored |
| Empty `sarc` | No tasks; listing prints nothing, exit 0 |

## Task name lookup

- Exact byte equality; no trimming or case folding.
- An empty task name is possible via a `: cmd` header, and matches an empty
  `argv[1]`.

## Process behavior

- The command is passed to `/bin/sh -c` as one string (via
  `std.sys.shell_command`).
- stdin, stdout, and stderr are inherited from the parent (the original uses
  `system()`); child output is not buffered or re-encoded.
- The shell handles quoting, pipelines, redirection, and expansion.

## Intentional differences from the C original

1. **Exit status**: the port propagates the child's exit code (or `128 + signal`)
   instead of the original's truncated `system()` value.
2. **Dynamic limits**: no 64-task cap, no 64-byte name/512-byte command buffers,
   and no 255-byte `fgets` chunk truncation.
3. **UTF-8**: invalid UTF-8 bytes in `sarc` are replaced lossily instead of copied
   verbatim. Valid UTF-8 files behave identically.

## Safety notes

- The original's fixed `strcat` buffers can overflow on oversized names/commands;
  the port cannot.
- Commands are arbitrary shell code, by design (same as the original).
