# Parity report

Port of `jvqtil/sar` (commit `c6e6183`, `rewrite` branch) from C to Blood 0.0.24.

## Summary

The Blood port reproduces the `sar` CLI, `sarc` parser, output messages, and
shell-based task execution. Legacy C sources (`sar.c`, `Makefile`) were removed;
`package.blood`, `main.blood`, and `main_tests.blood` replace them.

## Verification

```sh
blood check                      # ok
blood test                       # 7 passed, 0 failed
blood build --release -o sar     # built sar
spec/assets/capture.sh ./sar     # transcript matches baseline except accepted diffs
```

Baseline and port transcripts:

- `spec/assets/screenshots/cli-baseline.txt`
- `spec/assets/screenshots/cli-port.txt`

Diff of the two transcripts shows only the intentional differences listed below.

## Feature checklist

| Feature | Status | Evidence |
| --- | --- | --- |
| List tasks (`sar`) with `• ` bullets | ported | transcript § list basic; test `lists tasks with bullets` |
| Run named task via `/bin/sh -c` | ported | transcript § run build; test `propagates task exit code` |
| Inline command after `:` | ported | transcript § comments build |
| Tab/space continuation lines | ported | transcript § comments build; parse test |
| Comments, blank lines, colonless lines ignored | ported | transcript § no-colon; parse tests |
| Exact name match incl. trailing whitespace | ported | transcript § comments install / install-space |
| Duplicate names: list both, first runs | ported | transcript § dup |
| Extra args ignored | ported | transcript § extra args |
| `no such task found` exit 1 | ported | transcript § run unknown; test |
| `no sarc file found` exit 1 | ported | transcript § no sarc |
| Empty `sarc` → empty list, exit 0 | ported | transcript § empty list |
| Child stdio inherited (stdin/stdout/stderr) | ported | transcript § run build; fixtures/stdin |
| Unit tests | added | `main_tests.blood` (7 tests) |
| Legacy C removal | done | no `.c` or `Makefile` remains |

## Intentional differences

1. **Task exit status** — The original returns `system()`'s raw wait status
   truncated to `u8`, so a task exiting `n` usually makes `sar` exit `0`. The port
   returns `n` (and `128 + signal` for signal termination). Example: `fail3`
   exits `3` instead of `0`; `signal` exits `137` instead of `9`.
2. **No fixed limits** — The original caps tasks at 64, names at 64 bytes,
   commands at 512 bytes, and reads in 255-byte chunks that truncate long lines.
   The port uses dynamic strings and whole lines.
3. **UTF-8 handling** — Invalid UTF-8 in `sarc` is replaced lossily rather than
   passed through as raw bytes.

All three are improvements over the C implementation and do not affect valid
`sarc` files. User acceptance of these differences is requested at review.

## Remaining notes

- CI and public release automation were not added; they are gated on review
  approval.
- No upstream bugs beyond the above were observed.
