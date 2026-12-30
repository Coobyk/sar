# 11 — Assets

The project has no binary media assets (no textures, sounds, fonts, models, or
data packs). Its only artifacts are text fixtures and CLI transcripts.

| Path | Kind | Purpose | Redistribution |
| --- | --- | --- | --- |
| `spec/assets/fixtures/*/sarc` | Text fixtures | Reproducible parsing/CLI inputs | WTFPL-compatible; authored for this spec |
| `spec/assets/screenshots/cli-baseline.txt` | CLI transcript | Behavior of the C original (`c6e6183`) | Project output; safe to redistribute |
| `spec/assets/screenshots/cli-port.txt` | CLI transcript | Behavior of the Blood port | Project output; safe to redistribute |
| `spec/assets/capture.sh` | Shell script | Regenerates the CLI transcripts | Project-authored |

The upstream `readme`, `license`, and example `sarc` files are retained or
adapted under the WTFPL; no restricted assets are copied or shipped.

## Visual evidence note

Because the software is a CLI, the transcripts above serve as the visual
evidence required by the spec package format.
