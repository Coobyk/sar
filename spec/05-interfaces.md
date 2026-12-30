# 05 — Interfaces

## CLI

```
sar              # list task names
sar <task>       # run the first task named <task>
sar <task> ...   # extra arguments are ignored
```

- The working directory must contain `sarc`.
- Task names are case-sensitive and matched exactly (including trailing spaces).
- Only `argv[1]` is inspected as a task name.

## Output streams

- All `sar` messages are written to **stdout** (the original uses `printf`):
  - `no sarc file found\n`
  - `no such task found\n`
  - `• <name>\n` for each task (U+2022, ONE leading space)
- `sar` writes nothing to stderr itself.
- Task output goes directly to the inherited stdin/stdout/stderr of the child
  shell, not captured or reordered.

## Exit codes

| Situation | Original | Port |
| --- | --- | --- |
| Listed tasks / task succeeded | `0` | `0` |
| Missing `sarc` | `1` | `1` |
| Unknown task name | `1` | `1` |
| Task exits with code `n` | `(n << 8) & 0xFF` = `0` for typical `n` (raw `system()` status) | `n` |
| Task killed by signal `s` | `s` | `128 + s` |
| Task exit status unknown | — | `1` |

The exit-code difference is intentional; the original accidentally masked
`system()`'s wait status through its `u8`-truncated `main` return.

## Compatibility rules

- Preserve the `sarc` format, the exact messages, the bullet character, and the
  `stdout` channel for errors.
- Preserve shell execution and inherited stdio for tasks.
