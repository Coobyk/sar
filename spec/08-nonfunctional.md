# 08 — Nonfunctional requirements

## Performance

- Startup should be imperceptible (< ~50 ms) and independent of file size.
- Parsing is linear in the number of lines; task storage grows dynamically.

## Portability

- Target platform: POSIX/Linux x86_64 (the original uses `system()`, a POSIX
  shell, and the fixed file name `sarc`).
- Requires only a POSIX shell at runtime (`std.sys.shell_command`).
- No network access, no external services, no configuration files.

## Security

- By design, `sar` executes arbitrary shell commands from the project's `sarc`
  file; it must only be pointed at trusted files.
- The port does not add fixed-size buffer overflows for long names/commands.
- No secrets, credentials, or user data are read or written.

## Reliability

- Errors (missing file, unknown task) produce the original messages and exit 1.
- Child exit status is propagated accurately (intentional improvement).

## Accessibility / UI

- No graphical or terminal UI beyond plain stdout lines.
