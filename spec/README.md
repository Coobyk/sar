# SAR port specification

## Source

- Repository: <https://github.com/jvqtil/sar>
- Analyzed revision: `c6e61839eb` on branch `rewrite` ("add license")
- Original implementation: a single C file (`sar.c`), a `Makefile`, and a sample `sarc` file
- License: Do What The Fuck You Want To Public License (WTFPL) v2. Open source and
  compatible with verbatim or modified redistribution; the `license` file is preserved
  in the port.
- Classification: **open source with compatible terms** — analyzed directly, no
  clean-room separation required.

## Scope

- Full user-facing parity of the `sar` command-line task runner.
- Target language: Blood (toolchain `0.0.24`), POSIX/Linux.
- Destination: the Blood rewrite in this repository.

## Spec files

| File | Contents |
| --- | --- |
| [01-overview.md](01-overview.md) | Problem, users, capabilities, goals, non-goals |
| [02-features.md](02-features.md) | Complete feature matrix |
| [03-architecture.md](03-architecture.md) | Original and port structure, data flow |
| [04-data-and-formats.md](04-data-and-formats.md) | The `sarc` file format and parsing rules |
| [05-interfaces.md](05-interfaces.md) | CLI, exit codes, exact messages, I/O behavior |
| [06-user-flows.md](06-user-flows.md) | Step-by-step journeys with transcript references |
| [07-behavior-and-edge-cases.md](07-behavior-and-edge-cases.md) | Quirks, validation, limits |
| [08-nonfunctional.md](08-nonfunctional.md) | Portability, performance, security |
| [09-build-and-install.md](09-build-and-install.md) | Original build and Blood build/install |
| [10-parity-test-plan.md](10-parity-test-plan.md) | Feature-by-feature checks and acceptance |
| [11-assets.md](11-assets.md) | Assets, fixtures, and transcripts |

## Glossary

- **sarc**: the task definition file, read from the current working directory.
- **task**: a named entry in `sarc` with one or more shell command lines.
- **continuation line**: a line starting with a space or tab that appends a command
  line to the preceding task.

## Open questions

- None blocking. Two intentional behavior differences (exit-code propagation and
  line/buffer limits) are recorded in [PARITY.md](../PARITY.md) for acceptance.
