---
name: autojump
description: Build and install this Blood autojump checkout, configure the user's shell integration, and verify that autojump and the shell functions work.
---

# Install autojump

Use this skill for requests to install or configure the autojump implementation in this repository. Read the repository's `README.md` installation section first and honor the requested shell and install location. If the user does not specify them, detect the current platform and shell and prefer the repository-local `bin/` setup.

## Install

1. Confirm the checkout root, inspect the current shell startup file and PATH, and check whether autojump is already installed. Keep unrelated shell configuration intact and avoid adding duplicate PATH or source lines.
2. Build the Blood executable from the checkout root with `./build.sh`. The build produces `build/autojump`; `bin/autojump` is a launcher, not the compiled program.
3. Configure the requested shell using the matching integration file in `bin/`. Put the launcher directory on PATH before sourcing the integration. Source the integration in the shell startup file so its functions and hooks stay in the current shell; do not execute the integration as a child command.
4. For a copied launcher in a system directory such as `/usr/local/bin`, account for its relative lookup: it will not find this checkout's `build/autojump` from that location. Either set and export `AUTOJUMP_BLOOD_BIN` to the compiled executable's path or use a launcher inside the checkout. Keep the compiled executable at a stable path.
5. When system directories require elevated permissions, use the user's requested installation method. Do not overwrite an existing installation without inspecting it and preserving a recoverable copy when the user requested replacement.

## Verify

Open a fresh shell or start a clean shell process that sources the selected integration. Confirm that `autojump --version` succeeds, `AUTOJUMP_SOURCED` is `1`, and the shell function `j` is defined. For an actual jump check, use a temporary HOME and temporary directory: add the directory with `autojump --add`, invoke `j` with a matching query, and confirm the shell's resulting working directory. Avoid modifying the user's normal autojump database during this check.

If a check fails, inspect the launcher path, PATH order, exported `AUTOJUMP_BLOOD_BIN`, and whether the integration was sourced. Fix the installation and rerun the affected checks. Report the installed paths and observed verification results clearly.
