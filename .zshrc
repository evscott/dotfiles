# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Shell paths
export PATH="$HOME/bin:/usr/local/bin:$PATH"
export PATH="/opt/homebrew/opt/postgresql@16/bin:$PATH"
export PATH="$HOME/Library/Python/3.12/bin:$PATH"
export PATH="$PATH:/Applications/Obsidian.app/Contents/MacOS"

export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Shell defaults
export EDITOR="nvim"
export MANPATH="/usr/local/man:$MANPATH"

# Shell helpers
startdev() {
  # Derive the tmux session name from the current folder.
  local session="$(basename "$PWD")"

  if tmux has-session -t "$session" 2>/dev/null; then
    printf '\033]0;%s\007' "$session"
    exec tmux attach-session -t "$session"
  fi

  tmux new-session -d \
    -s "$session" \
    -c "$PWD"

  printf '\033]0;%s\007' "$session"
  exec tmux attach-session -t "$session"
}

# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
zstyle ':omz:update' mode reminder  # just remind me to update when it's time
zstyle ':omz:update' frequency 13

plugins=(
  git
  zsh-syntax-highlighting
  zsh-autosuggestions
  zsh-interactive-cd
  zsh-navigation-tools
  fzf
)

if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  source "$ZSH/oh-my-zsh.sh"
fi

# Aliases
alias vpn='sudo openvpn --config "$HOME/.ssh/vpn.ovpn"'
alias f="fzf"
alias j="z"
alias lzd="lazydocker"

# Tool initialization
if command -v pyenv >/dev/null 2>&1; then
  eval "$(pyenv init -)"
  eval "$(pyenv virtualenv-init -)"
fi

[[ -s "$HOME/.bun/_bun" ]] && source "$HOME/.bun/_bun"
[[ -f "$HOME/.local/bin/env" ]] && source "$HOME/.local/bin/env"

if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
fi

# Theme configuration
[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh
