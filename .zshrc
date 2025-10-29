# ================================
# Powerlevel10k Instant Prompt
# ================================
typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# ================================
# Soft Claude Dark Mode Color Palette
# ================================
# Define Claude's soft color scheme optimized for dark backgrounds
export CLAUDE_SOFT_ORANGE="#E8A87C"      # Soft warm orange (lighter for dark bg)
export CLAUDE_SOFT_PEACH="#F4B8A0"       # Gentle peach accent
export CLAUDE_SOFT_BROWN="#D4C5B9"       # Light warm brown (visible on dark)
export CLAUDE_SOFT_CREAM="#F0EBE5"       # Soft cream for highlights
export CLAUDE_SOFT_BEIGE="#E5DDD6"       # Warm light beige
export CLAUDE_SOFT_GRAY="#A8A29E"        # Warm muted gray
export CLAUDE_DARK_BG="#1A1817"          # Soft dark background
export CLAUDE_DARK_ACCENT="#2D2B28"      # Dark accent color
export CLAUDE_TEXT_LIGHT="#E8E4DE"       # Light text for dark backgrounds

# ================================
# Zinit Plugin Manager
# ================================
source ~/.local/share/zinit/zinit.git/zinit.zsh

# Theme + Plugins
zinit light romkatv/powerlevel10k
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-history-substring-search

# Productivity Plugins
zinit light rupa/z
zinit light agkozak/zsh-z
zinit light MichaelAquilina/zsh-you-should-use
zinit light djui/alias-tips
zinit light hlissner/zsh-autopair
zinit light wfxr/forgit
zinit ice as"program" pick"bin/git-fuzzy"; zinit light bigH/git-fuzzy
zinit ice as"program" from"gh-r" bpick"*linux*"; zinit load dandavison/delta
zinit ice as"program" from"gh-r" mv"bat* -> bat" pick"bat/bat"; zinit load sharkdp/bat
zinit ice as"program" from"gh-r" mv"eza* -> eza" pick"eza"; zinit load eza-community/eza
zinit ice as"program" from"gh-r" mv"fd* -> fd" pick"fd/fd"; zinit load sharkdp/fd
zinit light zpm-zsh/colorize
zinit light marlonrichert/zsh-autocomplete
zinit light b4b4r07/enhancd

# Turbo Load
zinit wait lucid for \
    OMZL::git.zsh \
    OMZP::git \
    OMZP::sudo \
    OMZP::command-not-found

# ================================
# Soft Claude Dark Mode Powerlevel10k Configuration
# ================================
# Custom P10k configuration with soft, dark-optimized Claude colors
typeset -g POWERLEVEL9K_MODE='nerdfont-complete'

# Prompt segments - clean and minimal for dark mode
typeset -g POWERLEVEL9K_LEFT_PROMPT_ELEMENTS=(
  dir                     # Current directory
  vcs                     # Git info
  prompt_char             # Prompt character
)

typeset -g POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS=(
  status                  # Exit code of last command
  command_execution_time  # Duration of last command
  background_jobs         # Background jobs indicator
  context                 # User@hostname
)

# Soft dark styling - using warm, muted colors for dark backgrounds
typeset -g POWERLEVEL9K_BACKGROUND=                     # Transparent background
typeset -g POWERLEVEL9K_{LEFT,RIGHT}_{LEFT,RIGHT}_WHITESPACE=  # No surrounding whitespace
typeset -g POWERLEVEL9K_{LEFT,RIGHT}_SUBSEGMENT_SEPARATOR='  ' # Gentle spacing
typeset -g POWERLEVEL9K_{LEFT,RIGHT}_SEGMENT_SEPARATOR=        # No harsh separators

# Directory styling - Soft orange on dark accent
typeset -g POWERLEVEL9K_DIR_FOREGROUND='208'            # Soft orange text (ANSI 208)
typeset -g POWERLEVEL9K_DIR_BACKGROUND='237'            # Dark gray background (ANSI 237)
typeset -g POWERLEVEL9K_DIR_SHORTENED_FOREGROUND='216'  # Soft peach for shortened
typeset -g POWERLEVEL9K_DIR_ANCHOR_FOREGROUND='223'     # Light cream for anchors
typeset -g POWERLEVEL9K_SHORTEN_STRATEGY=truncate_to_unique
typeset -g POWERLEVEL9K_SHORTEN_DIR_LENGTH=1
typeset -g POWERLEVEL9K_DIR_MAX_LENGTH=60

# Git/VCS styling - Soft, warm colors for dark mode
typeset -g POWERLEVEL9K_VCS_CLEAN_FOREGROUND='151'      # Soft green (ANSI 151)
typeset -g POWERLEVEL9K_VCS_CLEAN_BACKGROUND='237'      # Dark background
typeset -g POWERLEVEL9K_VCS_UNTRACKED_FOREGROUND='216'  # Soft peach
typeset -g POWERLEVEL9K_VCS_UNTRACKED_BACKGROUND='237'
typeset -g POWERLEVEL9K_VCS_MODIFIED_FOREGROUND='208'   # Soft orange
typeset -g POWERLEVEL9K_VCS_MODIFIED_BACKGROUND='237'

# Prompt character - Soft colors for dark mode
typeset -g POWERLEVEL9K_PROMPT_CHAR_OK_VIINS_FOREGROUND='208'    # Soft orange when OK
typeset -g POWERLEVEL9K_PROMPT_CHAR_ERROR_VIINS_FOREGROUND='174' # Soft brown when error
typeset -g POWERLEVEL9K_PROMPT_CHAR_OK_VICMD_FOREGROUND='151'    # Soft green when OK
typeset -g POWERLEVEL9K_PROMPT_CHAR_ERROR_VICMD_FOREGROUND='174' # Soft brown when error

# Status styling - Gentle, non-alarming for dark mode
typeset -g POWERLEVEL9K_STATUS_ERROR_FOREGROUND='174'    # Soft brown instead of red
typeset -g POWERLEVEL9K_STATUS_ERROR_BACKGROUND='237'    # Dark background
typeset -g POWERLEVEL9K_STATUS_OK_FOREGROUND='151'       # Soft green
typeset -g POWERLEVEL9K_STATUS_OK_BACKGROUND='237'

# Command execution time - Soft and unobtrusive
typeset -g POWERLEVEL9K_COMMAND_EXECUTION_TIME_FOREGROUND='251'  # Light gray
typeset -g POWERLEVEL9K_COMMAND_EXECUTION_TIME_BACKGROUND='237'  # Dark background

# Background jobs - Gentle indication
typeset -g POWERLEVEL9K_BACKGROUND_JOBS_FOREGROUND='237'  # Dark text
typeset -g POWERLEVEL9K_BACKGROUND_JOBS_BACKGROUND='208'  # Soft orange background

# Context (user@host) - Subtle presence
typeset -g POWERLEVEL9K_CONTEXT_DEFAULT_FOREGROUND='251'  # Light gray
typeset -g POWERLEVEL9K_CONTEXT_DEFAULT_BACKGROUND='237'  # Dark background

# ================================
# Shell Settings
# ================================
bindkey -v
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
setopt histignorealldups sharehistory histignoredups

autoload -Uz compinit
compinit

# ================================
# Soft Claude Dark Mode Syntax Highlighting
# ================================
# Configure zsh-syntax-highlighting with warm, soft colors for dark backgrounds
ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets pattern cursor)

# Soft, warm highlighting optimized for dark terminals
ZSH_HIGHLIGHT_STYLES[default]='none'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=208'           # Soft orange
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=151,bold'      # Soft green, bold
ZSH_HIGHLIGHT_STYLES[suffix-alias]='fg=208,underline'  # Soft orange, underlined
ZSH_HIGHLIGHT_STYLES[global-alias]='fg=151'            # Soft green
ZSH_HIGHLIGHT_STYLES[precommand]='fg=208,underline'    # Soft orange, underlined
ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=174'        # Soft brown
ZSH_HIGHLIGHT_STYLES[autodirectory]='fg=208,underline' # Soft orange, underlined
ZSH_HIGHLIGHT_STYLES[path]='fg=151,underline'          # Soft green, underlined
ZSH_HIGHLIGHT_STYLES[path_pathseparator]='fg=174'      # Soft brown
ZSH_HIGHLIGHT_STYLES[path_prefix_pathseparator]='fg=174'
ZSH_HIGHLIGHT_STYLES[globbing]='fg=208'                # Soft orange
ZSH_HIGHLIGHT_STYLES[history-expansion]='fg=151,bold'  # Soft green, bold
ZSH_HIGHLIGHT_STYLES[command-substitution]='fg=174'    # Soft brown
ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]='fg=208'
ZSH_HIGHLIGHT_STYLES[process-substitution]='fg=174'
ZSH_HIGHLIGHT_STYLES[process-substitution-delimiter]='fg=208'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=151'    # Soft green
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=151'    # Soft green
ZSH_HIGHLIGHT_STYLES[back-quoted-argument]='fg=174'
ZSH_HIGHLIGHT_STYLES[back-quoted-argument-delimiter]='fg=208'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=223'  # Light cream
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=223'  # Light cream
ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=223'
ZSH_HIGHLIGHT_STYLES[rc-quote]='fg=223'
ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]='fg=208'
ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]='fg=208'
ZSH_HIGHLIGHT_STYLES[back-dollar-quoted-argument]='fg=208'
ZSH_HIGHLIGHT_STYLES[assign]='fg=174'
ZSH_HIGHLIGHT_STYLES[redirection]='fg=208'
ZSH_HIGHLIGHT_STYLES[comment]='fg=242'                 # Muted gray
ZSH_HIGHLIGHT_STYLES[named-fd]='fg=174'
ZSH_HIGHLIGHT_STYLES[numeric-fd]='fg=174'
ZSH_HIGHLIGHT_STYLES[arg0]='fg=151'                    # Soft green
ZSH_HIGHLIGHT_STYLES[bracket-error]='fg=174'           # Soft brown instead of red
ZSH_HIGHLIGHT_STYLES[bracket-level-1]='fg=208'         # Soft orange
ZSH_HIGHLIGHT_STYLES[bracket-level-2]='fg=151'         # Soft green
ZSH_HIGHLIGHT_STYLES[bracket-level-3]='fg=223'         # Light cream
ZSH_HIGHLIGHT_STYLES[bracket-level-4]='fg=174'         # Soft brown
ZSH_HIGHLIGHT_STYLES[bracket-level-5]='fg=242'         # Muted gray
ZSH_HIGHLIGHT_STYLES[cursor-matchingbracket]='standout'

# ================================
# Clipboard Integration (Linux)
# ================================
# Requires xclip (install via pacman -S xclip)

copy-file() {
    if [ -f "$1" ]; then
        cat "$1" | xclip -selection clipboard
        echo -e "\033[38;5;208mFile '$1' copied to clipboard\033[0m"  # Soft orange message
    else
        echo -e "\033[38;5;174mFile not found: $1\033[0m"  # Soft brown error
    fi
}

copy-pwd() {
    pwd | xclip -selection clipboard
    echo -e "\033[38;5;208mCurrent directory copied to clipboard\033[0m"
}

# Pipe any command output to clipboard: cmd | cclip
alias cclip="xclip -selection clipboard"

# ================================
# Soft Claude Dark Mode Aliases
# ================================
# EZA with transparent backgrounds - only text colors
alias ls='eza -la --icons --git --color=always'
alias ll='eza -la --icons --git --tree --color=always' 
alias tree='eza --tree --color=always'

# Grep with soft highlighting
alias grep='grep --color=auto'
export GREP_COLOR='1;38;5;208'  # Soft orange highlighting

# Standard aliases
alias cl='clear'
alias g='git'
alias vi='nvim'
alias vim='nvim'

# Tool aliases with dark mode theming
alias cat='bat --theme="OneHalfDark" --style=numbers,changes,header'
alias find='fd'
alias preview='bat --theme="OneHalfDark" --style=numbers,changes,header'
alias copy='copy-file'
alias cpwd='copy-pwd'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias mkdir='mkdir -p'

# Git aliases
alias gst='git status'
alias gco='git checkout'
alias gaa='git add .'
alias gcm='git commit -m'
alias gps='git push'
alias gpl='git pull'
alias glog='git log --oneline --graph --decorate'

# Linux replacements
alias open='xdg-open'

# ssh xterm
alias ssh='TERM=xterm-256color ssh'

# ================================
# HDMI Display Management
# ================================
function hdmi() {
  case "$1" in
    connect)
      xrandr --output HDMI-1 --auto --right-of eDP-1
      echo -e "\033[38;5;208mHDMI connected and extended to the right of primary display.\033[0m"
      ;;
    disconnect)
      xrandr --output HDMI-1 --off
      echo -e "\033[38;5;208mHDMI disconnected.\033[0m"
      ;;
    mirror)
      xrandr --output HDMI-1 --auto --same-as eDP-1
      echo -e "\033[38;5;208mHDMI mirrored with primary display.\033[0m"
      ;;
    *)
      echo "Usage: hdmi [connect|disconnect|mirror]"
      ;;
  esac
}

# ================================
# Bluetooth Shortcuts
# ================================
alias bt='bluetuith'

# ================================
# Wi-Fi Helpers (nmcli)
# ================================
alias wifi-list='nmcli device wifi list'
wifi-connect() {
    if [ -z "$1" ]; then
        echo "Usage: wifi-connect <SSID> [password]"
    else
        nmcli device wifi connect "$1" password "$2"
    fi
}

# ================================
# Sound Shortcuts
# ================================
alias sound=pavucontrol

# ================================
# Key Bindings
# ================================
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

# ================================
# Environment Variables with Soft Claude Dark Theme
# ================================
export PAGER='bat --theme="OneHalfDark"'
export MANPAGER='bat -l man -p --theme="OneHalfDark"'

# FZF with soft Claude dark colors - warm and cozy for dark backgrounds
export FZF_DEFAULT_OPTS="
  --height 40% 
  --layout=reverse 
  --border 
  --color=fg:#E8E4DE,bg:#1A1817,hl:#E8A87C
  --color=fg+:#F0EBE5,bg+:#2D2B28,hl+:#F4B8A0
  --color=info:#A8A29E,prompt:#E8A87C,pointer:#F4B8A0
  --color=marker:#E8A87C,spinner:#D4C5B9,header:#D4C5B9
  --color=border:#2D2B28"

# Delta (git diff) with dark theme
export DELTA_FEATURES="+side-by-side"

# ================================
# LS_COLORS with transparent backgrounds - only text colors
# ================================
# Custom LS_COLORS using soft, warm text colors with NO backgrounds
# Format: filetype=text_color (no background colors)
export LS_COLORS="di=1;38;5;208:ln=1;38;5;151:so=0;38;5;242:pi=0;38;5;242:ex=1;38;5;223:bd=0;38;5;242:cd=0;38;5;242:su=1;38;5;208:sg=1;38;5;151:tw=1;38;5;208:ow=1;38;5;151:"

# ================================
# EZA Colors - Transparent backgrounds only
# ================================
# Configure EZA to use only text colors, no backgrounds
export EZA_COLORS="\
da=38;5;242:\
di=38;5;208:\
ex=38;5;223:\
fi=38;5;251:\
ln=38;5;151:\
or=38;5;174:\
ow=38;5;208:\
so=38;5;242:\
pi=38;5;242:\
bd=38;5;242:\
cd=38;5;242:\
su=38;5;208:\
sg=38;5;151:\
tw=38;5;208:\
uu=38;5;251:\
un=38;5;174:\
gu=38;5;151:\
gn=38;5;174:\
ur=38;5;208:\
uw=38;5;216:\
ux=38;5;223:\
ue=38;5;223:\
gr=38;5;151:\
gw=38;5;216:\
gx=38;5;223:\
tr=38;5;174:\
tw=38;5;216:\
tx=38;5;223:\
sn=38;5;242:\
sb=38;5;242:\
xa=38;5;174"

# ================================
# Additional Soft Claude Dark Mode Functions
# ================================
# Function to show soft Claude dark color palette
show-claude-colors() {
    echo -e "\n🌙 Soft Claude AI Dark Mode Color Palette:"
    echo -e "   \033[48;5;208m     \033[0m Soft Orange: $CLAUDE_SOFT_ORANGE"
    echo -e "   \033[48;5;216m     \033[0m Soft Peach:  $CLAUDE_SOFT_PEACH" 
    echo -e "   \033[48;5;223m     \033[0m Soft Cream:  $CLAUDE_SOFT_CREAM"
    echo -e "   \033[48;5;251m     \033[0m Soft Brown:  $CLAUDE_SOFT_BROWN"
    echo -e "   \033[48;5;174m     \033[0m Soft Gray:   $CLAUDE_SOFT_GRAY"
    echo -e "   \033[48;5;237m     \033[0m Dark Accent: $CLAUDE_DARK_ACCENT"
    echo ""
}

# Welcome message with soft Claude dark colors
claude-welcome() {
    echo -e "\033[38;5;208m"
    echo "  ╭──────────────────────────────────────╮"
    echo "  │   Welcome to Soft Claude Dark!      │"
    echo "  │   Warm, cozy, and easy on the eyes. │"
    echo "  ╰──────────────────────────────────────╯"
    echo -e "\033[0m"
}

# Function to toggle between light and dark Claude themes
toggle-claude-mode() {
    if [[ -f ~/.claude-dark-mode ]]; then
        # Switch to light mode
        rm ~/.claude-dark-mode
        echo -e "\033[38;5;173mSwitched to soft Claude light mode!\033[0m"
    else
        # Switch to dark mode
        touch ~/.claude-dark-mode
        echo -e "\033[38;5;208mSwitched to soft Claude dark mode!\033[0m"
    fi
    exec zsh  # Reload shell
}

# Function to ensure completely transparent backgrounds
ensure-transparent-theme() {
    # Force all P10k backgrounds to be transparent
    export POWERLEVEL9K_BACKGROUND=
    export POWERLEVEL9K_LEFT_SEGMENT_SEPARATOR=
    export POWERLEVEL9K_RIGHT_SEGMENT_SEPARATOR=
    export POWERLEVEL9K_LEFT_SUBSEGMENT_SEPARATOR=' '
    export POWERLEVEL9K_RIGHT_SUBSEGMENT_SEPARATOR=' '
    
    # Ensure no backgrounds on any segment
    for segment in DIR VCS PROMPT_CHAR STATUS COMMAND_EXECUTION_TIME BACKGROUND_JOBS CONTEXT TIME VIRTUALENV NVM RBENV AWS KUBECONTEXT DOCKER_MACHINE TERRAFORM; do
        export "POWERLEVEL9K_${segment}_BACKGROUND="
        export "POWERLEVEL9K_${segment}_CLEAN_BACKGROUND="
        export "POWERLEVEL9K_${segment}_UNTRACKED_BACKGROUND="
        export "POWERLEVEL9K_${segment}_MODIFIED_BACKGROUND="
        export "POWERLEVEL9K_${segment}_STAGED_BACKGROUND="
        export "POWERLEVEL9K_${segment}_CONFLICTED_BACKGROUND="
        export "POWERLEVEL9K_${segment}_LOADING_BACKGROUND="
        export "POWERLEVEL9K_${segment}_OK_BACKGROUND="
        export "POWERLEVEL9K_${segment}_ERROR_BACKGROUND="
        export "POWERLEVEL9K_${segment}_DEFAULT_BACKGROUND="
    done
    
}

# Auto-detect terminal background and adjust
detect-terminal-theme() {
    # This is a simple heuristic - you may need to adjust based on your terminal
    if [[ "$TERM_PROGRAM" == "iTerm.app" ]] || [[ "$COLORTERM" == "truecolor" ]]; then
        if [[ ! -f ~/.claude-dark-mode ]]; then
            touch ~/.claude-dark-mode
        fi
    fi
}

# ================================
# Zinit Annexes
# ================================
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# ================================
# Startup
# ================================
# Detect terminal theme on startup
detect-terminal-theme

# Force transparent backgrounds on startup
ensure-transparent-theme

# Show soft Claude colors on shell startup (comment out if you don't want this)
# claude-welcome

### End of Soft Claude Dark Mode Zinit configuration

. "$HOME/.local/bin/env"
eval "$(uv generate-shell-completion zsh)"
