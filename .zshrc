# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
    source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Plugins

# git clone --depth 1 -- https://github.com/marlonrichert/zsh-autocomplete.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autocomplete
# git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
# git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
# git clone https://github.com/fdellwing/zsh-bat.git $ZSH_CUSTOM/plugins/zsh-bat
# source ~/zshrc-plugins/zsh-autocomplete/zsh-autocomplete.plugin.zsh 

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
# ZSH_THEME="robbyrussell"
ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
# bat has to be installed first: brew install bat
plugins=(git z zsh-autosuggestions zsh-syntax-highlighting zsh-bat)

# adding it as a regular Oh My ZSH! plugin will not work properly
export PATH="~/zshrc-plugins/zsh-autocomplete/src:$PATH"

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

alias gs="git status"
alias ga="git add ."

acp(){
	# Check the current branch name
	current_branch=$(git rev-parse --abbrev-ref HEAD)

	if [ "$current_branch" = "main" ] || [ "$current_branch" = "master" ] || [ "$current_branch" = "develop" ]; then
		echo "Warning: You are on the '$current_branch' branch, Aborting add, commit, and push"
		return 1
	fi

	git add .
	git commit -m "wip"

	# Try pushing the branch normally
	# The 2>&1 part redirects any error messages (from stderr) to stdout, so both normal output and error messages can be processed by grep
	# The -q option makes grep operate in "quiet" mode, meaning it won’t output any matched lines; it only returns a success or failure status
	if git push 2>&1 | grep -q "fatal: The current branch $current_branch has no upstream branch"; then
		# If the branch has no upstream, push with --set-upstream
		echo "Setting upstream and pushing..."
		git push --set-upstream origin "$current_branch"
	else
		git push
	fi
	echo "Pushed successfully."
}

# usage: rebasewithmain [-p] "commit message"
# -p: force push after rebasing
rebasewithmain() {
  local push_flag=false
  local OPTIND opt

  while getopts "p" opt; do
    case "$opt" in
      p) push_flag=true ;;
    esac
  done
  shift $((OPTIND - 1))

  local message="$1"
  if [[ -z "$message" ]]; then
    echo "Usage: rebasewithmain [-p] \"commit message\""
    return 1
  fi

  git fetch origin main || return 1
  git reset --soft origin/main || return 1
  git commit -m "$message" || return 1

  if [[ "$push_flag" == true ]]; then
    git push --force
  fi
}

setup_dev() {
  local dir="${1:-.}"
  dir=$(cd "$dir" && pwd) || { echo "Invalid directory: $1"; return 1; }
  SESSION="dev"

  tmux has-session -t $SESSION 2>/dev/null

  if [ $? != 0 ]; then
    # Window 1: Claude Code (top, full width) | two terminals (bottom: left + right)
    tmux new-session -d -s $SESSION -n "Claude Code + Terminals" -c "$dir"
    tmux split-window -v -p 30 -t $SESSION:0.0 -c "$dir"
    tmux split-window -h -p 50 -t $SESSION:0.1 -c "$dir"
    tmux send-keys -t $SESSION:0.0 "claude" C-m

    # Window 2: Neovim Full Screen
    tmux new-window -t $SESSION -n "Neovim" -c "$dir"
    tmux send-keys -t $SESSION:1 "nvim" C-m

    # Focus on Claude pane
    tmux select-window -t $SESSION:0
    tmux select-pane -t $SESSION:0.0
  fi

  tmux attach-session -t $SESSION
}

alias reveal="open -R"
alias oz="nvim ~/.zshrc"
alias kb="cd /Volumes/NO_NAME/knowledge_base"
alias wm='cd "/Volumes/[C] Windows 11/Users/logan/repos"'

eval $(/opt/homebrew/bin/brew shellenv)

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/logan/.cache/lm-studio/bin"

# Add Go binaries to PATH
export PATH=$PATH:$(go env GOPATH)/bin

# Add pyenv to PATH
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"
# for claude code - ~/.local/bin/claude
export PATH="$HOME/.local/bin:$PATH"

# Mason-installed tools (clang-format, clangd, ...) — appended so system binaries win on conflicts
export PATH="$PATH:$HOME/.local/share/nvim/mason/bin"

# Add wezterm command to $PATH. So we can run wezterm instead of /Applications/WezTerm.app/Contents/MacOS/wezterm ls-fonts
export PATH="$PATH:/Applications/WezTerm.app/Contents/MacOS"

# history setup
HISTFILE=$HOME/.zhistory
SAVEHIST=1000
HISTSIZE=999
setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify

# brew install eza zoxide
alias ls="eza --icons=always"

# --- enable Zoxide (better cd) ---
# After visiting a directory such as ~/repos/portfolio, later you can just do `cd port`
eval "$(zoxide init zsh)"

# commenting out because with this alias activated, cd autocomplete won't work on folders or files that have not been visited before
# alias cd="z"

# opencode
export PATH=/Users/logan/.opencode/bin:$PATH

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

# Untracked secrets (API tokens, e.g. JIRA_*). Never commit this file.
[[ -f ~/.secrets.zsh ]] && source ~/.secrets.zsh


export OPENROUTER_API_KEY=xxxx
