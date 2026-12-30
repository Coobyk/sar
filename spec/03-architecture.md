# 03 — Architecture

## Original (C)

`sar.c` is a single translation unit:

1. `fopen("sarc", "r")` — on failure, print `no sarc file found` and return 1.
2. Read lines with `fgets(line, 256, f)` into a fixed `struct task tasks[64]`
   (`char name[64]`, `char cmd[512]`), stripping `\r`/`\n`.
3. Skip empty lines and `#` lines. A line starting with `\t` or a space while at
   least one task exists appends `line + 1` plus `\n` to the previous task's
   command. Otherwise, split at the first `:`; the left side is the name and the
   right side (if any) becomes the first command line.
4. With no CLI argument, print `• ` + each name. Otherwise, find the first exact
   name match and `system()` its command; return the raw `system()` status. If not
   found, print `no such task found` and return 1.

The `Makefile` just compiles `sar.c` into `sar` (`cc -o sar sar.c -Wall -Wextra`).

## Port (Blood)

| File | Responsibility |
| --- | --- |
| `package.blood` | Blood package metadata; entry `sar.main` |
| `main.blood` | `Task`, `parse_tasks`, `execute`, `dispatch`, `app`, `main` |
| `main_tests.blood` | Parsing, listing, unknown-task, and exit-code tests |
| `sarc` | Self-hosted tasks: `build`, `test`, `install` |

Data flow:

```
main -> app (read sarc, decode UTF-8 lossily)
     -> parse_tasks (text -> Vec<Task>)
     -> dispatch (list or find task)
     -> execute (shell_command -> spawn_io with inherited stdio -> wait -> exit code)
```

State is held only in memory for the duration of one invocation. The port uses
`Vec<Task>` instead of fixed C arrays, so there are no task-count or buffer limits.

## Dependencies and services

- Standard library only: `std.sys.{Env, Fs, Process, Stdio}` and `std.os.args`.
- No external crates or packages.
- Commands are executed with `std.sys.shell_command` and `std.sys.spawn_io` using
  `std.sys.StdinMode.Inherit` and `std.sys.Stream.Inherit` for all three stdio
  streams, matching `system()`.

## Constraints

- The file name `sarc` is fixed in the current working directory.
- Only the first CLI argument is a task name.
- The command is passed verbatim to the shell; the port does not tokenize it.
