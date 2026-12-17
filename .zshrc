# zmodload zsh/zprof

# =========================================================
# History
# =========================================================

HISTFILE="$XDG_STATE_HOME/zsh/history"
# HISTFILE=~/.zsh_histfile
HISTSIZE=5000
SAVEHIST=5000

setopt SHARE_HISTORY  # Share command history across all open shells
setopt APPEND_HISTORY # Append to the history file, don’t overwrite it
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_FIND_NO_DUPS
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY         # show !!/!$ expansions for review instead of running them immediately
setopt HIST_REDUCE_BLANKS  # strip superfluous whitespace before saving
setopt EXTENDED_HISTORY    # record timestamp + duration (see: history -i)


autoload -Uz compinit
compinit -C


# History search using arrow keys
autoload -U up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search   # Up arrow
bindkey '^[[B' down-line-or-beginning-search # Down arrow

# different option setup
setopt extendedglob nomatch menucomplete 
setopt interactive_comments

# Disable Ctrl+S / Ctrl+Q flow control
stty stop undef
stty start undef

# disable visual highlight for pasted text on terminal
zle_highlight=('paste:none')

# =========================================================
# Shell behaviour
# =========================================================
setopt AUTOCD
setopt NOBEEP
setopt NUMERIC_GLOB_SORT  # sort file10 after file9, not after file1
# unsetopt BEEP

# Set vim motions to terminal 
bindkey -v

# completions 
# Initialize completion with cached metadata file
# (dir must exist, otherwise the dump is never written and compinit rescans every startup)
[[ -d "$XDG_CACHE_HOME/zsh" ]] || mkdir -p "$XDG_CACHE_HOME/zsh"
compinit -d "$XDG_CACHE_HOME/zsh/zcompdump"

fpath=(~/.config/zsh/completions $fpath)
autoload -Uz compinit && compinit 
zstyle ':completion:*' menu select 
zstyle ':completion:*' matcher-list '' 'm:{a-zA-Z}={A-Za-z}' 
# zstyle ':completion::complete:lsof:*' menu yes select 
zmodload zsh/complist 
# compinit 
_comp_options+=(globdots) # Include hidden files.





autoload -U up-line-or-beginning-search 
autoload -U down-line-or-beginning-search 
zle -N up-line-or-beginning-search 
zle -N down-line-or-beginning-search 

# Colors 
autoload -Uz colors && colors

# Useful Functions 
source "$ZDOTDIR/functions" 

zsh_add_file "prom/prompt" 
zsh_add_file "alias/aliases"
zsh_add_file "sources"
zsh_add_file "keys"


# Plugins
zsh_add_plugin "zsh-users/zsh-autosuggestions"
zsh_add_plugin "zsh-users/zsh-syntax-highlighting"


# Java setup
export JAVA_HOME=/opt/java21
export PATH=$JAVA_HOME/bin:$PATH

export MAVEN_HOME=/opt/maven
export PATH=$MAVEN_HOME/bin:$PATH

# Setup for claude
export PATH="$HOME/.local/bin:$PATH"
export CLAUDE_CONFIG_DIR="$HOME/.config/claude"
# ADD colors to LS_COLORS form the repo sharkdp/vivid
# export LS_COLORS="$(vivid generate one-dark)"

# export SDKMAN_DIR="$HOME/.sdkman"
# [[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

# Source - https://stackoverflow.com/a
# Posted by Pamput
# Retrieved 2025-11-19, License - CC BY-SA 3.0


# Source - https://stackoverflow.com/a
# Posted by TruMan1, modified by community. See post 'Timeline' for change history
# Retrieved 2025-11-19, License - CC BY-SA 4.0

# Homebrew
# eval "$(/opt/homebrew/bin/brew shellenv)"
#
# # Homebrew: Python
# export PATH="/opt/homebrew/opt/python@3.11/bin:$PATH"
# export EDITOR="nvim"
#
#
# . "$HOME/.local/bin/env"
# zprof
#

# =========================================================
# Smart directory navigation
# =========================================================
# Initialize zoxide (must come after compinit so its `z` completions get registered)
eval "$(zoxide init zsh)"

