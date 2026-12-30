# 02 — Features

| ID | Feature | Input | Behavior | Output | Errors | Priority |
| --- | --- | --- | --- | --- | --- | --- |
| F1 | Discover tasks | `sar` (no task argument) | Read `sarc` from cwd and list task names in file order | `• <name>\n` per task (U+2022 bullet, one leading space) | missing `sarc` → `no sarc file found\n`, exit 1 | must |
| F2 | Run task | `sar <name>` | Find the first task whose name equals `<name>` exactly, then run its command via `/bin/sh -c` with inherited stdin/stdout/stderr | Child I/O passes through unchanged | missing `sarc` → `no sarc file found\n`, exit 1; unknown name → `no such task found\n`, exit 1 | must |
| F3 | Inline commands | `name: command` on one line | Text after the first colon (verbatim, including any leading space) becomes the task's first command line | Child output | none | must |
| F4 | Continuation lines | Lines starting with a tab or space | The line minus its first byte is appended to the preceding task's command followed by `\n` | Child output | none | must |
| F5 | Comments and blank lines | Lines starting with `#`, empty lines | Ignored while parsing (a whitespace-prefixed `#` is not a comment; see edge cases) | — | none | must |
| F6 | Lines without a colon | Stray text at column 0 | Ignored | — | none | must |
| F7 | Duplicate task names | Two tasks with the same name | Both are listed; the first one is executed | — | none | must |
| F8 | Extra CLI arguments | `sar <name> <extra>...` | Extra arguments after the first are ignored | — | none | must |
| F9 | Empty `sarc` file | Zero-byte `sarc` | No tasks: list prints nothing, exit 0; any task name is unknown | — | — | must |
| F10 | Exact name matching | Task name text before `:` | Names are matched verbatim, including trailing spaces (`install :` needs `sar "install "`) | — | — | must |
| F11 | Child exit status | Task exits non-zero or by signal | The port returns the child's exit code (or 128 + signal for signals) | — | — | must (intentional difference; see PARITY.md) |
| F12 | Shell execution | Any task command | Commands run through the system shell (`/bin/sh -c`) | Shell diagnostics pass through | Shell errors surface on stderr | must |
