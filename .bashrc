# shellcheck shell=bash
# $HOME/.bashrc
# /qompassai/dotfiles/.config/bash
# Qompass AI - thin shim: all real configuration lives in the XDG tree
# (~/.config/bash/bashrc + conf.d). Nothing else belongs in this file.

[[ $- != *i* ]] && return

# GPG agent: hand this session's tty to the agent BEFORE any config runs pass lookups
export GPG_TTY="$(tty)"
gpg-connect-agent updatestartuptty /bye > /dev/null 2>&1

if [ -r "$HOME/.config/bash/bashrc" ]; then
    . "$HOME/.config/bash/bashrc"
fi
. "$HOME/.cargo/env"

# Unity CLI
case ":${PATH}:" in *:"$HOME/.local/bin":*) ;; *) export PATH="$HOME/.local/bin:$PATH" ;; esac
export SUDO_EDITOR=nvim
