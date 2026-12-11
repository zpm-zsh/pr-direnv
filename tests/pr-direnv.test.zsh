#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors
load_plugin pr-direnv

unset DIRENV_DIR
run_hooks
assert_eq '' "$pr_direnv" 'hidden without DIRENV_DIR'

DIRENV_DIR='-/home/user/myproject'
run_hooks
assert_eq " 󱁿 myproject" "$(plain "$pr_direnv")" 'symbol and directory name, leading dash stripped'

DIRENV_DIR='/home/user/other'
run_hooks
assert_eq " 󱁿 other" "$(plain "$pr_direnv")" 'works without the dash prefix'

PR_DIRENV_SYMBOL='E'
run_hooks
assert_eq ' E other' "$(plain "$pr_direnv")" 'PR_DIRENV_SYMBOL set after load is used'

PR_DIRENV_SYMBOL='%'
DIRENV_DIR='-/tmp/50%d'
run_hooks
assert_eq ' % 50%d' "$(plain "$pr_direnv")" 'a literal % is shown'
assert_eq 0 "$(plain "$pr_direnv" | grep -c '%{')" 'a literal % does not open a prompt escape'

unset DIRENV_DIR
run_hooks
assert_eq '' "$pr_direnv" 'hidden again after leaving the directory'

harness_finish
