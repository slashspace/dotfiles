# ============================================
# Zsh Configuration — powered by Sheldon
# ============================================

export ZSH_COMPDUMP="$HOME/.cache/zsh/zcompdump-$ZSH_VERSION"
export EDITOR=nvim
export VISUAL=nvim
# Starship and fzf follow the macOS appearance.
# A prompt redraw reads the current appearance. While idle, one shared watcher
# sleeps on the system notification and wakes each shell with SIGUSR1.
__dotfiles_appearance_now() {
  if defaults read -g AppleInterfaceStyle >/dev/null 2>&1; then
    echo dark
  else
    echo light
  fi
}
__dotfiles_apply_appearance() {
  local mode fzf_colors
  mode=$(__dotfiles_appearance_now)
  __dotfiles_appearance=$mode
  if [[ $mode == dark ]]; then
    export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
    fzf_colors="bg:#0a0a0a,bg+:#1f1f1f,fg:#ffffff,fg+:#ffffff,hl:#37f499,hl+:#04d1f9,info:#b7bfce,prompt:#37f499,pointer:#f94dff,marker:#37f499,spinner:#f94dff,header:#987afb,border:#3d3d3d,gutter:#0a0a0a,query:#ffffff,separator:#525252"
  else
    export STARSHIP_CONFIG="$HOME/.config/starship/starship-light.toml"
    fzf_colors="bg:#eef1f5,bg+:#e0e6ee,fg:#1c2128,fg+:#1c2128,hl:#0c7a40,hl+:#0c6e88,info:#5c6672,prompt:#0c7a40,pointer:#a832a0,marker:#0c7a40,spinner:#a832a0,header:#5b3fd4,border:#c9d1db,gutter:#eef1f5,query:#1c2128,separator:#8b939f"
  fi
  if command -v fzf &>/dev/null; then
    export FZF_DEFAULT_OPTS=" \
      --height=90% --reverse --border=rounded --padding=1 \
      --bind=ctrl-j:down,ctrl-k:up \
      --color=$fzf_colors"
  fi
}
__dotfiles_appearance_unregister() {
  rm -f "${XDG_STATE_HOME:-$HOME/.local/state}/appearance-clients/$$"
}
TRAPUSR1() {
  __dotfiles_apply_appearance
  zle && zle reset-prompt
}
__dotfiles_ensure_appearance_watch() {
  local watch="$HOME/.config/sketchybar/plugins/appearance-watch.py"
  local pidfile="${XDG_STATE_HOME:-$HOME/.local/state}/appearance-watch.pid"
  [[ -f $watch ]] || return
  if [[ -f $pidfile ]] && kill -0 "$(cat "$pidfile")" 2>/dev/null; then
    return
  fi
  python3 -c 'import os, sys
if os.fork() > 0:
    os._exit(0)
os.setsid()
os.execvp(sys.argv[1], [sys.argv[1], sys.argv[2]])' python3 "$watch" >/dev/null 2>&1 || true
}
mkdir -p "${XDG_STATE_HOME:-$HOME/.local/state}/appearance-clients"
print -r -- $$ > "${XDG_STATE_HOME:-$HOME/.local/state}/appearance-clients/$$"
autoload -Uz add-zsh-hook
add-zsh-hook precmd __dotfiles_apply_appearance
add-zsh-hook zshexit __dotfiles_appearance_unregister
__dotfiles_apply_appearance
__dotfiles_ensure_appearance_watch

# --- Atuin (shell history). Bind Ctrl-R after vi-mode loads. ---
export ATUIN_NOBIND="true"
if command -v atuin &>/dev/null; then
  eval "$(atuin init zsh)"
fi

# Ctrl+G opens the git picker. zsh-vi-mode resets keys, so this runs from zvm_after_init.
fzf-git-menu-widget() {
  if ! git rev-parse --is-inside-work-tree &>/dev/null; then
    zle -M 'fzf-git: not a git repository'
    return
  fi
  local action
  action=$(printf '%s\n' files branches hashes tags remotes stashes worktrees \
    | fzf --prompt='git> ' --height=40% --reverse --bind='ctrl-j:down,ctrl-k:up') || true
  zle reset-prompt
  [[ -n $action ]] && zle "fzf-git-${action}-widget"
}

fzf_git_setup() {
  [[ -f "$HOME/.config/zsh/fzf-git.sh" ]] || return
  source "$HOME/.config/zsh/fzf-git.sh"
  zle -N fzf-git-menu-widget
  local mode object letter
  for object in files branches tags remotes hashes stashes lreflogs each_ref worktrees; do
    letter=${object[1]}
    for mode in emacs vicmd viins; do
      bindkey -M "$mode" -r "^G^${(U)letter}"
      bindkey -M "$mode" -r "^G${letter}"
    done
  done
  for mode in emacs vicmd viins; do
    bindkey -M "$mode" '^G' fzf-git-menu-widget
  done
}

function zvm_after_init() {
  if command -v atuin &>/dev/null; then
    bindkey -M viins '^r' atuin-search-viins
    bindkey -M vicmd '^r' atuin-search-viins
  fi
  fzf_git_setup
}

# --- Sheldon (plugin manager) ---
eval "$(sheldon source)"

# --- Completion ---
# Use a daily compinit cache: skips full security check on hot starts.
mkdir -p "${ZSH_COMPDUMP%/*}"
autoload -Uz compinit
if [[ -n "$ZSH_COMPDUMP"(#qN.mh+24) ]]; then
  compinit -C -d "$ZSH_COMPDUMP"
else
  compinit -d "$ZSH_COMPDUMP"
fi

# --- History ---
HISTFILE="$HOME/.local/state/zsh/history"
HISTSIZE=10000
SAVEHIST=20000

mkdir -p "${HISTFILE:h}"
if [[ ! -f $HISTFILE ]]; then
  touch $HISTFILE
  chmod 600 $HISTFILE
fi

setopt appendhistory
setopt extendedhistory
setopt sharehistory
setopt incappendhistory
setopt histignoredups
setopt histignorespace
setopt autocd

autoload -Uz history-search-end
zle -N history-beginning-search-backward-end history-search-end
zle -N history-beginning-search-forward-end history-search-end
bindkey '^[[A' history-beginning-search-backward-end
bindkey '^[[B' history-beginning-search-forward-end

# --- Aliases ---
alias path='echo -e ${PATH//:/\\n}'
alias c='clear'
alias e='exit'
alias ..='cd ..'
alias ...='cd ../../'
alias vim='nvim'
alias rsynct='rsync -avh --progress --partial'

# Git. gs/ga/gc/glog stay short; the rest follow the common git-plugin set.
alias gt='git'
alias gs='git status -sb'
alias gst='git status'
alias ga='git add .'
alias gaa='git add --all'
alias gc='git commit -m'
alias glog='git log --oneline --graph --all'
alias gd='git diff'
alias gds='git diff --staged'
alias gco='git checkout'
alias gb='git branch'
alias gp='git push'
alias gl='git pull'
alias gh-create='gh repo create --private --source=. --remote=origin && git push -u --all && gh browse'

# --- Tools ---
if command -v starship &>/dev/null; then
  eval "$(starship init zsh)" >/dev/null 2>&1
fi

if command -v fzf &>/dev/null; then
  source <(fzf --zsh)
  export FZF_CTRL_T_OPTS="
    --preview 'bat -n --color=always {}'
    --bind 'ctrl-/:change-preview-window(down|hidden|)'"
  export FZF_COMPLETION_TRIGGER='::'
  export FZF_DEFAULT_COMMAND='fd --hidden --strip-cwd-prefix --exclude .git'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND='fd --type=d --hidden --strip-cwd-prefix --exclude .git'
  __dotfiles_apply_appearance

  fzf_git_setup

  alias f='fzf --preview "bat --style=numbers --color=always --line-range :500 {}"'
  alias fh="history 1 | sed -E 's/^[[:space:]]*[0-9]+[[:space:]]+//' | fzf"
  fcd() { local dir; dir=$(fd --type d --hidden --exclude .git | fzf) && cd "$dir" }
  fgb() { local branch; branch=$(git branch --format='%(refname:short)' | fzf) && git checkout "$branch" }
  fgl() { git log --oneline | fzf --preview 'git show {1}' | awk '{print $1}' }
  fkill() { local pid; pid=$(ps aux | fzf | awk '{print $2}') && kill -9 "$pid" }
  fman() { local cmd; cmd=$(print -l ${(k)commands} | fzf) && man "$cmd" }
fi

if command -v eza &>/dev/null; then
  alias ls='eza --long --no-filesize --color=always --icons=always --no-user --group-directories-first'
  alias ll='ls'
  alias la='eza --long --all --no-filesize --color=always --icons=always --no-user --group-directories-first'
  alias tree='eza --tree --level=3 --all --icons=always --group-directories-first -I .git'
  alias dtree='eza --tree --level=3 --all --only-dirs --icons=always --group-directories-first -I .git'
fi

if command -v lazygit &>/dev/null; then
  alias lg='lazygit'
fi

if command -v bat &>/dev/null; then
  alias cat='bat --paging=never --style=plain'
  alias catt='bat'
  alias cata='bat --show-all --paging=never --style=plain'
fi

if command -v zoxide &>/dev/null; then
  eval "$(zoxide init zsh --no-cmd)"
  z() { __zoxide_z "$@" }
  zi() { __zoxide_zi "$@" }
  cd() {
    if [[ $# -eq 0 ]]; then
      builtin cd ~
    elif [[ -d "$1" ]] || [[ "$1" = '-' ]] || [[ "$1" =~ ^[-+][0-9]+$ ]]; then
      builtin cd "$@"
    else
      __zoxide_z "$@"
    fi
  }
  alias cdd='cd -'
fi

# --- Local overrides ---
# Machine-specific config (PATH additions, secrets, language SDKs,
# work-only aliases) belongs in ~/.zshrc.local.
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
[[ -s "$BUN_INSTALL/_bun" ]] && source "$BUN_INSTALL/_bun"

# >>> grok installer >>>
export PATH="$HOME/.grok/bin:$PATH"
fpath=(~/.grok/completions/zsh $fpath)
autoload -Uz compinit && compinit -C
# <<< grok installer <<<
