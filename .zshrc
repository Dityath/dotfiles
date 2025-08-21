# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# === Zinit Plugin Manager Initialization ===
source ~/.local/share/zinit/zinit.git/zinit.zsh

# === Essential Plugins (Your Current Setup) ===
zinit light romkatv/powerlevel10k
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-history-substring-search
zinit light tolkonepiu/catppuccin-powerlevel10k-themes

# === NEW PRODUCTIVITY PLUGINS ===

# ≡ƒÜÇ Fast directory jumping
zinit light rupa/z                           # Jump to frequently used directories
zinit light agkozak/zsh-z                   # Alternative to z with more features

# ≡ƒôü Better file operations
zinit light MichaelAquilina/zsh-you-should-use  # Reminds you to use aliases
zinit light djui/alias-tips                 # Shows available aliases for commands
zinit light hlissner/zsh-autopair           # Auto-close brackets, quotes, etc.

# ≡ƒöì Enhanced search and navigation
zinit light wfxr/forgit                     # Interactive git with fzf
zinit ice as"program" pick"bin/git-fuzzy"
zinit light bigH/git-fuzzy                  # Fuzzy git interface

# ≡ƒôï Clipboard integration for WSL
zinit ice as"program" from"gh-r" bpick"*linux*"
zinit load dandavison/delta                 # Better git diff viewer

# ≡ƒÄ¿ Better cat with syntax highlighting (bat)
zinit ice as"program" from"gh-r" mv"bat* -> bat" pick"bat/bat"
zinit load sharkdp/bat

# ≡ƒôé Better ls (exa/eza)
zinit ice as"program" from"gh-r" mv"eza* -> eza" pick"eza"
zinit load eza-community/eza

# ≡ƒöì Better find (fd)
zinit ice as"program" from"gh-r" mv"fd* -> fd" pick"fd/fd"
zinit load sharkdp/fd

# ≡ƒîê Colorize command output
zinit light zpm-zsh/colorize

# ΓÜí Fast command suggestions based on history
zinit light marlonrichert/zsh-autocomplete

# ≡ƒÄ» Smart cd that learns your habits
zinit light b4b4r07/enhancd

# === Turbo Loading (Load plugins asynchronously for faster startup) ===
zinit wait lucid for \
    OMZL::git.zsh \
    OMZP::git \
    OMZP::sudo \
    OMZP::command-not-found

# === Core Shell Settings & Customizations ===
bindkey -v
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
setopt histignorealldups sharehistory histignoredups

autoload -Uz compinit
compinit

# === WSL Clipboard Integration ===
# Function to copy file contents to Windows clipboard
copy-file() {
    if [ -f "$1" ]; then
        cat "$1" | clip.exe
        echo "File '$1' copied to clipboard"
    else
        echo "File not found: $1"
    fi
}

# Function to copy current directory to Windows clipboard
copy-pwd() {
    pwd | clip.exe
    echo "Current directory copied to clipboard"
}

# Function to copy command output to clipboard
alias cclip="| clip.exe"

# === Enhanced Aliases ===
# Your existing aliases
alias ls='eza -la --icons --git'            # Use eza instead of ls
alias ll='eza -la --icons --git --tree'     # Tree view
alias grep='grep --color=auto'
alias cl='clear'
alias g='git'
alias vi='nvim'
alias vim='nvim'

# New productivity aliases
alias cat='bat'                             # Use bat instead of cat
alias find='fd'                             # Use fd instead of find
alias tree='eza --tree'                     # Better tree command
alias preview='bat --style=numbers,changes,header'
alias copy='copy-file'                      # Copy file contents to clipboard
alias cpwd='copy-pwd'                       # Copy current directory
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias mkdir='mkdir -p'                      # Create parent directories

# Git aliases
alias gst='git status'
alias gco='git checkout'
alias gaa='git add .'
alias gcm='git commit -m'
alias gps='git push'
alias gpl='git pull'
alias glog='git log --oneline --graph --decorate'

# WSL specific aliases
alias open='explorer.exe'                   # Open file explorer
alias code='code.exe'                       # Open VS Code
alias clip='clip.exe'                       # Direct clipboard access

# === Key Bindings ===
# Bind Up and Down arrows to history substring search
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

# === Environment Variables ===
# Set bat as the default pager
export PAGER='bat'
export MANPAGER='bat -l man -p'

# FZF configuration (if you install fzf)
export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border'

# === Theme Configuration ===
apply_catppuccin rainbow mocha

# Load annexes
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

. "$HOME/.local/bin/env"
export PATH=$PATH:$(go env GOPATH)/bin
export PATH=$PATH:$HOME/go/bin
