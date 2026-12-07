# Show this file
alias a="bat $HOME/.config/zsh/alias.zsh"

# Show every keybinding and alias (opens rendered, see editorAssociations in VSCode settings)
alias cheat="code $DOTFILES/cheatsheets/index.md"
alias cheat-dot="code $DOTFILES/cheatsheets/dotfiles.md"
alias cheat-dot-t="frogmouth $DOTFILES/cheatsheets/dotfiles.md"
alias cheat-gen="$DOTFILES/scripts/generate-cheatsheet.py"

# Shell and PATH helpers
alias path="echo $PATH | tr ':' '\n'"
alias src="source ~/.zshrc"
alias o="open ."
alias pk="bat package.json"

# Saner defaults
alias mkdir='mkdir -pv'
alias mv="mv -v"
alias rm="rm -i -v"

# (P)NPM
alias ni="pnpm i"
alias ns="pnpm start"
alias nd="pnpm dev"
alias nt="pnpm test"
alias nb="pnpm build"

# GIT
alias g="git"
alias lg="lazygit"

# Herdr
alias hr="herdr-reset"
alias hs="herdr-reset --soft"
# New worktree in its own workspace: wt TICKET title words [-t fix|chore]
alias wt="herdr-worktree"
# Remove this worktree and its workspace (branch is kept)
alias wtr="herdr-worktree rm"

# Homebrew commands
alias bi="brew install"
alias bu="brew uninstall"
alias bup="brew upgrade"
alias bfile="brew bundle dump --global --force"

# Keep ~/.Brewfile in sync after installs and removals
brew() {
	command brew "$@" || return
	case $1 in
		install|uninstall|remove|rm|reinstall|tap|untap)
			command brew bundle dump --global --force --quiet ;;
	esac
}

# Remap ls to eza
alias ls="eza --all --hyperlink"
alias ls-p="eza --all --absolute=on"

# Show git alias
alias gita="git config --get-regexp alias"

# Dotfiles helpers
alias dot="/usr/bin/git --git-dir=$HOME/.dotfiles.git/ --work-tree=$HOME"
alias lg-dot='lazygit --git-dir="$HOME/.dotfiles.git" --work-tree="$HOME"'
alias dotcommit='GIT_DIR="$HOME/.dotfiles.git" GIT_WORK_TREE="$HOME" aicommit2'
