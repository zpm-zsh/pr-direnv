#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
fi

: ${PR_DIRENV_SYMBOL:='󱁿'}

typeset -g pr_direnv

_pr_direnv() {
  if [[ -z "$DIRENV_DIR" ]]; then
    pr_direnv=''
    return
  fi

  local dir="${${DIRENV_DIR#-}:t}"
  local text="${PR_DIRENV_SYMBOL//\%/%%}"
  [[ -n "$dir" ]] && text+="${text:+ }${dir//\%/%%}"

  if [[ -n "$text" ]]; then
    pr_direnv=" %{${c[yellow]}${c[bold]}%}${text}%{${c[reset]}%}"
  else
    pr_direnv=''
  fi
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _pr_direnv
_pr_direnv
