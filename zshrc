# ---------------------------------------------------------------------
# 1. ENVIRONMENT & PATHS
# ---------------------------------------------------------------------
# Homebrew Setup
eval "$(/opt/homebrew/bin/brew shellenv)"
fpath+=("/opt/homebrew/share/zsh/site-functions")

# NVM (Node Version Manager)
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"


# ---------------------------------------------------------------------
# 2. ALIASES
# ---------------------------------------------------------------------
# System & Navigation
alias ls='ls --color'
alias refresh='source ~/.zshrc'
alias edz='nano ~/.zshrc && source ~/.zshrc'

# Package Management (Brew)
unalias brew 2>/dev/null
alias brew='sudo -iHu jackie brew'
alias bs='brew search'
alias bi='brew install'

# Development (Python & Go)
alias py='python3'
alias cv='python3 -m venv .venv'
alias av='deactivate &> /dev/null; source .venv/bin/activate'
alias dv='deactivate'

# ---------------------------------------------------------------------
# 3. FUNCTIONS
# ---------------------------------------------------------------------
# Create Virtual Env, Activate, and Upgrade Pip
cva() {
    python3 -m venv .venv && source .venv/bin/activate && pip install --upgrade pip
}

# Move items to archive with a timestamp
archive() {
    mkdir -p ~/4-Archive
    for item in "$@"; do
        local filename=$(basename "$item")
        mv "$item" ~/4-Archive/"$(date +%Y-%m-%d)_$filename"
    done
}

# ---------------------------------------------------------------------
# 4.INIT
# ---------------------------------------------------------------------
if [ -f "$HOME/.inazarc" ]; then
    source "$HOME/.inazarc"
fi




# Always Last
eval "$(starship init zsh)"

