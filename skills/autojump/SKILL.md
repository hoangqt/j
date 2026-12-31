---
name: autojump
description: Build and install this Blood autojump checkout, configure the user's shell integration, and verify that autojump and the shell functions work.
disable-model-invocation: true
---

# Install autojump

Install autojump from the `j` repository. Follow `README.md` and the user's shell and location choices. Defaults: the user's default shell and `$HOME/.local/bin`.

## Install

1. Inspect the checkout, shell startup file, PATH, and existing installation. Clone `git@github.com:hoangqt/j.git` if needed.
2. From the checkout root, run `./build.sh`.
3. Copy `build/autojump` to `$HOME/.local/bin/autojump`. Copy the matching integration from `bin/` to `$HOME/.local/bin/autojump.<shell>` (for example, `bin/autojump.zsh`).
4. Add the install directory to PATH before sourcing the integration in the default shell's startup file. For zsh:

   ```sh
   # autojump
   export PATH="$HOME/.local/bin:$PATH"
   source "$HOME/.local/bin/autojump.zsh"
   ```

   Keep existing configuration intact and avoid duplicate autojump lines. Source the integration in the current shell.
5. Inspect an existing installation before replacing it; keep a backup when replacement is requested.

## Verify

In a fresh shell, confirm `autojump --version`, `AUTOJUMP_SOURCED=1`, and that `j` is defined. With a temporary HOME, add a test directory using `autojump --add`, run `j` with a matching query, and confirm the working directory.

If verification fails, check the executable path, PATH order, and integration sourcing, then fix and retry. Report installed paths and results.
