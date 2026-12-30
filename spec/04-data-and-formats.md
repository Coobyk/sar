# 04 — Data and formats

## The `sarc` file

`sarc` is a plain-text file in the current working directory. Encoding is
treated as UTF-8 by the port (invalid bytes are replaced lossily).

### Grammar (line-oriented)

For each line, after stripping a trailing `\n` and/or `\r`:

1. If the line is empty (`""`) or starts with `#`, ignore it.
2. If the line starts with a tab (`0x09`) or space (`0x20`) **and** at least one
   task exists, append `line[1..]` + `"\n"` to the last task's command.
3. Otherwise, find the first `:`:
   - No colon: ignore the line.
   - Colon at index `c`: task name is `line[..c]`; if there are characters after
     the colon, the command starts as `line[c+1..]` + `"\n"`, else `""`.
     Append the task.

### Examples

```text
build:
	echo one
	echo two

test: sh ./tests/general-test.sh
```

Tasks:

| Name | Command |
| --- | --- |
| `build` | `echo one\necho two\n` |
| `test` | ` sh ./tests/general-test.sh\n` |

Note the leading space on the inline `test` command: it comes from the space
after the colon and is passed to the shell unchanged.

### Task record

- `name: str` — verbatim text before the first colon, including any trailing
  whitespace.
- `cmd: str` — zero or more command lines, each ending in `\n`.

## Original limits (do not replicate)

The C original uses fixed buffers and `fgets` in 256-byte chunks:

| Limit | Original behavior |
| --- | --- |
| 64 tasks | Parsing stops after 64 task headers |
| 64-byte task name | Overflow (undefined behavior) for longer names |
| 512-byte command | Overflow (undefined behavior) for longer commands |
| 255-byte line chunks | A command line longer than 255 bytes is split; the continuation chunk starts with a non-whitespace character and is dropped, truncating the command |

The Blood port removes these limits: task names and commands are dynamic
strings, and lines are parsed whole. This is an intentional, accepted difference
(see [PARITY.md](../PARITY.md)).
