# swish-learn

An interactive terminal UI (TUI) written in **Swish** ([AchillesOrg/Swish](https://github.com/AchillesOrg/Swish)) that teaches anyone how to write fast, clean CLI apps in Swish — step by step, with live runnable demos on your own machine.

## Quick Install

```sh
curl -fsSL https://hub.mandrusia.tech/AchillesOrg/swish-learn/raw/main/install.sh | sh
```

## Quick Start

```sh
# Run immediately with Swish
swish run swish-learn.swish

# Or build a standalone native binary
swish build swish-learn.swish swish-learn
./swish-learn
```

## CLI Flags

```sh
./swish-learn           # Launch the interactive 6-lesson TUI
./swish-learn --list    # List all lessons
./swish-learn --cheat   # Print a 1-page Swish cheat sheet
./swish-learn --help    # Show usage
```

## Lessons Included

1. **Printing & Variables** (`let`, `print`, `\(...)`)
2. **Building a CLI** (`cli`, `flag`, auto `--help`)
3. **Built-in System Info** (`sys.model`, `sys.cpu`, `sys.memoryGB`, `sys.loadPercent`) — *with live output from your machine*
4. **Running Shell Commands** (`$("...")`) — *with live output*
5. **Loops & Timers** (`repeat`, `sleep`) — *with live countdown*
6. **Build, Run & Autocomplete** (`swish run`, `swish build`, `swish lsp`) — *with interactive quiz*
