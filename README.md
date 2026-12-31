# autojump in Blood

Rewrite [autojump](https://github.com/wting/autojump) in Blood.

## Build and verify

```sh
./build.sh
blood check
blood test
```

## Installation

Paste this into coding agent.

```text
Use $autojump to install this checkout for zsh.
```

## TODO

- **macOS data migration:** Upstream moves a legacy database from `~/.local/share/autojump/` into `~/Library/autojump/` when it finds that old directory. It moves both `autojump.txt` and `autojump.txt.bak`, then removes the old autojump directory and removes `~/.local/share/` if it is empty. The Blood implementation selects `~/Library/autojump/` but does not migrate legacy files, so an existing database in the old location is not picked up automatically.
- **Backup age policy:** Upstream refreshes `autojump.txt.bak` only when it is missing or more than 24 hours old. The Blood implementation currently copies the latest database to the backup after every save, so it replaces the prior backup more frequently.

The Blood tests port the upstream matcher and utility cases. The original Python test suite exercises Python modules directly and cannot run against a Blood executable; the ported Blood tests run equivalent assertions against the Blood functions.
