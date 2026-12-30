HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE

export GPG_TTY=$TTY

# Toolchains
source /usr/share/nvm/nvm.sh
source "$SDKMAN_DIR/bin/sdkman-init.sh"

# oh-my-zsh. The install is read-only, so caches live in the home directory.
export ZSH=/usr/share/oh-my-zsh
export ZSH_CACHE_DIR=$HOME/.cache/oh-my-zsh
export ZSH_COMPDUMP=$ZSH_CACHE_DIR/.zcompdump
mkdir -p "$ZSH_CACHE_DIR/completions"
zstyle ':omz:update' mode disabled
ZSH_THEME="gallois"
# Not gpg-agent or ssh-agent: both would fight the agents VS Code forwards.
plugins=(git docker docker-compose rust golang npm node uv bun sudo extract)
source $ZSH/oh-my-zsh.sh

zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
zstyle ':completion:*' menu no

# fzf: Ctrl+R history, Ctrl+T files, Alt+C directories
source <(fzf --zsh)

# Order matters: fzf-tab after compinit, syntax highlighting last.
source /usr/share/zsh/plugins/fzf-tab/fzf-tab.plugin.zsh
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
