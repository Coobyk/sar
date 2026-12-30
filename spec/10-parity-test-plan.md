# 10 — Parity test plan

## Fixtures

| Fixture | Purpose |
| --- | --- |
| `basic` | Multi-task listing and execution, blank lines |
| `empty` | Zero-byte `sarc` |
| `comments` | Comments, inline command, tab/space continuations, `install :` name whitespace |
| `no-colon` | Stray lines ignored |
| `dup` | Duplicate task names |
| `fail` | Task output/errors and non-zero exits |
| `longline` | 300-character command line (original truncates, port does not) |
| `signal` | Task killed by `kill -9` |
| `no-sarc` | Directory without `sarc` |

## Comparison procedure

1. Build the original from commit `c6e6183` in a sandbox and capture
   `spec/assets/screenshots/cli-baseline.txt` using
   `spec/assets/capture.sh <original-binary>`.
2. Build the port with `blood build --release -o sar` and capture
   `spec/assets/screenshots/cli-port.txt` with the same script.
3. Diff the two transcripts. The only accepted differences are:
   - `fail1` exit `1` vs `0`
   - `fail3` exit `3` vs `0`
   - `signal` exit `137` vs `9`
   - `longline` full 300 characters vs truncated line
4. Every other line (stdout bytes, stderr bytes, exit codes) must match.

## Acceptance checklist

| Check | Evidence | Status |
| --- | --- | --- |
| List tasks with `• ` prefix | `cli-port.txt` § list basic; test `lists tasks with bullets` | pass |
| Run task via shell with inherited output | `cli-port.txt` § run build; test `propagates task exit code` | pass |
| Inline command and continuations | `cli-port.txt` § comments build; test `parses tasks with continuation lines` | pass |
| Comments/blank/stray lines ignored | `cli-port.txt` § no-colon; tests | pass |
| Exact name matching incl. whitespace | `cli-port.txt` § comments install / install-space | pass |
| Duplicate names: list both, run first | `cli-port.txt` § dup list / dup build | pass |
| Unknown task message and exit 1 | `cli-port.txt` § run unknown; test `reports unknown task` | pass |
| Missing `sarc` message and exit 1 | `cli-port.txt` § no sarc | pass |
| Empty `sarc` | `cli-port.txt` § empty list | pass |
| Extra args ignored | `cli-port.txt` § extra args | pass |
| Child exit status propagated | `cli-port.txt` § fail1/fail3/signal | pass (intentional difference) |
| stdin inherited | `spec/assets/fixtures/stdin` manual check | pass |
| No legacy C sources | `rg --files` shows no `.c`/`Makefile` | pass |
| Unit tests | `blood test` → 7 passed | pass |

## Commands

```sh
blood check
blood test
blood build --release -o sar
spec/assets/capture.sh ./sar > /tmp/cli-port.txt
```
