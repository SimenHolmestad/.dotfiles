#!/bin/sh
# Claude Code status line - inspired by af-magic zsh theme

input=$(cat)

cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd')
model=$(echo "$input" | jq -r '.model.display_name')
used=$(echo "$input" | jq -r '.context_window.used_percentage // empty')

# Shorten home directory to ~
home="$HOME"
short_cwd="${cwd/#$home/\~}"

# Git branch (skip optional locks)
git_branch=""
if git -C "$cwd" rev-parse --git-dir > /dev/null 2>&1; then
  branch=$(git -C "$cwd" -c core.useBuiltinFSMonitor=false symbolic-ref --short HEAD 2>/dev/null || git -C "$cwd" rev-parse --short HEAD 2>/dev/null)
  if [ -n "$branch" ]; then
    git_dirty=""
    if ! git -C "$cwd" diff --quiet 2>/dev/null || ! git -C "$cwd" diff --cached --quiet 2>/dev/null; then
      git_dirty="*"
    fi
    git_branch=" (${branch}${git_dirty})"
  fi
fi

# Context usage
ctx_info=""
if [ -n "$used" ]; then
  ctx_info=" | ctx: ${used}%"
fi

printf "\033[38;5;75m%s\033[0m | \033[38;5;105m%s\033[0m%s" \
  "$git_branch" \
  "$model" \
  "$ctx_info"
