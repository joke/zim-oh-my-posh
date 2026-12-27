#!/usr/bin/env zsh
# Smoke test of the module: is the oh-my-posh prompt set up?
# It runs a real interactive zsh in a pseudo terminal.
# It does not depend on oh-my-posh's default theme.
#
# usage: mise exec -- zsh -f test/smoke.zsh

emulate -R zsh
zmodload zsh/zpty

local module=${0:A:h:h}
local tmp=$(mktemp -d)
local output=

cleanup() {
  zpty -d shell 2>/dev/null
  command rm -rf $tmp
}
fail() {
  print -u2 -r -- "FAIL: $1"
  print -u2 -r -- "shell output: ${(V)output}"
  cleanup
  exit 1
}

# Reads the shell output until the condition holds, for at most 10 seconds.
wait_for() {
  local chunk
  repeat 100; do
    while zpty -r -t shell chunk; do output+=$chunk; done
    eval $1 && return 0
    sleep 0.1
  done
  return 1
}

(($+commands[oh-my-posh])) || fail 'oh-my-posh is not on PATH'

# The static zsh that mise installs does not find its own functions, such as compinit.
local -a zsh_functions=(${commands[zsh]:A:h:h}/share/zsh/*/functions(N/))

# Work on a copy, so the test starts without cached files and leaves the repository clean.
command cp -r $module/init.zsh $module/functions $tmp/
command rm -f $tmp/functions/_*(N)

print -r -- '{"version": 3, "blocks": [{"type": "prompt", "alignment": "left", "segments": [{"type": "text", "style": "plain", "template": "SMOKE>"}]}]}' >$tmp/theme.omp.json

# The order is the one zimfw uses: fpath, module, compinit.
print -r -- "fpath=($tmp/functions $zsh_functions \$fpath)
source $tmp/init.zsh" >$tmp/.zshrc

# start outside of the repository, so no project configuration applies
cd $tmp
zpty -b shell "env HOME=$tmp ZDOTDIR=$tmp POSH_CONFIG=$tmp/theme.omp.json XDG_CACHE_HOME=$tmp TERM=xterm zsh -d -i"

# prompt: the shell shows the prompt from our theme
wait_for '[[ $output == *"SMOKE>"* ]]' || fail 'the oh-my-posh prompt is not set up'
print 'ok - oh-my-posh prompt is set up'

cleanup
