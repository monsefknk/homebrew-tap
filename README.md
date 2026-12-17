# monsefknk/tap — Homebrew formulae for small Mac command-line tools

[![CI](https://github.com/monsefknk/homebrew-tap/actions/workflows/ci.yml/badge.svg)](https://github.com/monsefknk/homebrew-tap/actions/workflows/ci.yml)
![License: MIT](https://img.shields.io/badge/license-MIT-green)

One `brew install` for each of my command-line tools. These are the same universal binaries (Apple
silicon and Intel) as each tool's GitHub release. Because Homebrew downloads them, there's no
quarantine flag to clear by hand.

<!-- GIF placeholder: brew install monsefknk/tap/juice, then juice -->

## Install

```bash
brew install monsefknk/tap/juice
```

Or tap once and install by name:

```bash
brew tap monsefknk/tap
brew install juice ghosts loud
```

`scrub` and `vet` are also the names of different tools in Homebrew's main repository. Install those two with the full name, `monsefknk/tap/scrub` and `monsefknk/tap/vet`, to get these.

## Formulae

| Formula | What it does |
|---|---|
| [`scrub`](https://github.com/monsefknk/Scrub) | Reclaims gigabytes from stale `node_modules`, `target`, `.build`, DerivedData, venvs and more |
| [`frame`](https://github.com/monsefknk/Frame) | Turns raw App Store screenshots into framed marketing images |
| [`rook`](https://github.com/monsefknk/Rook) | A small, readable chess engine: play it in your terminal, analyze positions, or plug it into a GUI over UCI |
| [`vet`](https://github.com/monsefknk/Vet) | Checks a Mac app before you trust it: who signed it, notarization, Rosetta, entitlements, what it installs |
| [`loud`](https://github.com/monsefknk/Loud) | Measures loudness like streaming services do: LUFS, loudness range and true peak, with platform verdicts |
| [`juice`](https://github.com/monsefknk/Juice) | Your MacBook's battery and charger in plain words: health, cycles, why it isn't charging, real watts |
| [`ghosts`](https://github.com/monsefknk/Ghosts) | What runs in the background on your Mac, and the launch agents that deleted apps left behind |
| [`swatch`](https://github.com/monsefknk/Swatch) | The dominant colours of any image in your terminal, or as CSS, SwiftUI or JSON |

## Usage

Once installed, each tool is on your `PATH`; `<tool> --help` lists its options. To update:

```bash
brew upgrade monsefknk/tap/juice
```

## How it works

Each formula downloads `<name>-macos-universal.tar.gz` from the tool's latest release, checks its
SHA-256, and installs the binary into Homebrew's `bin`. Its test runs `<name> --version`. The tools
are built and released by each repository's own CI from tagged commits.

## Build from source

The formulae install release binaries. To build a tool yourself, clone its repository and run
`swift build -c release`; each README has the details.

## Roadmap

- [ ] Bottles built by CI instead of release downloads
- [ ] Linux formulae for the tools that also run on Linux (Scrub and Rook)
- [ ] Update formulae automatically when a tool publishes a release

## Known limitations

- **macOS only** for now, although Scrub and Rook also release Linux binaries.
- **The binaries are ad-hoc signed, not notarized.** Homebrew installs them without a quarantine flag, so they run as is.

## Contributing

Problems installing a tool belong here; bugs in a tool belong in its repository. See
[CONTRIBUTING.md](CONTRIBUTING.md).

## License

MIT © Monsef Kounka
