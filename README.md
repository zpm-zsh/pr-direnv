# pr-direnv

Prompt segment for ZSH that shows a [direnv](https://direnv.net) indicator while an environment is loaded: a symbol and the name of the directory that owns the `.envrc`.

The plugin sets `$pr_direnv` (empty when `$DIRENV_DIR` is unset, otherwise a string starting with one space). It reads only the environment, no commands are run.

```sh
PROMPT='$pr_direnv ...REST OF PROMPT'
```

## Settings

Set these before the prompt is drawn; they are read on every prompt.

| Variable | Default | Description |
|---|---|---|
| `PR_DIRENV_SYMBOL` | `󱁿` (U+F107F, nf-md-folder_cog) | Symbol before the directory name |

`%` in the symbol and in the directory name is escaped.

## Prerequisites

Depends on [zsh-colors](https://github.com/zpm-zsh/colors) (loaded automatically by zpm). The default symbol needs a Nerd Font.

## Installation

Add `zpm load zpm-zsh/pr-direnv` to your `.zshrc`.

## Tests

```sh
PROMPT_BUILDER=/path/to/prompt-builder zsh tests/pr-direnv.test.zsh
```
