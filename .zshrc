#export TERM=xterm
export TERM="xterm-256color"

# Path to your oh-my-zsh installation.
export ZSH=$HOME/.oh-my-zsh

#ZSH_THEME="tony"
ZSH_THEME="tony-k"

# motivate
# toilet -f future "Hello Tony. Have Faith!"
#toilet -f future "There's no substitute"
#toilet -f future "for hard work"

#POWERLEVEL9K_LEFT_PROMPT_ELEMENTS=(disk_usage load ram os_icon root_indicator context dir vcs ir_writable status)


#POWERLEVEL9K_MODE="awesome-fontconfig"
POWERLEVEL9K_MODE="nerdfont-complete"

# Add a space in the first prompt
#POWERLEVEL9K_MULTILINE_FIRST_PROMPT_PREFIX="%f"
# Visual customisation of the second prompt line
local user_symbol=">"
if [[ $(print -P "%#") =~ "#" ]]; then
    user_symbol = "#"
fi


plugins=(git 
		python 
		#rake 
		sudo 
		zsh-autosuggestions 
		zsh-syntax-highlighting
		web-search
		extract
		#history
		last-working-dir
		golang
)
source $ZSH/oh-my-zsh.sh


# ANTS added form forcing 'rm -fRv' that was annoyingly asking for
# confirmation to delete files regardless of the -f -R switches
setopt rm_star_silent

# ANTS added for rm * etc
setopt +o nomatch

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
if [[ -f ~/.zsh_functions ]]; then
	source ~/.zsh_functions
fi
	

if [ -f ~/.zsh_aliases ]; then
    . ~/.zsh_aliases
fi

export BROWSER="/usr/bin/brave"

alias cls='echo -ne '\''\033c'\'
# Ants uncommented because installed zsh-autocomplete
autoload -U compinit

#export PATH=$PATH:$HOME/.local/share/gem/ruby/3.0.0/bin
export PATH=$PATH:/usr/local/go/bin
#
#ANTS added for '$ . = $ . ~/.zshrc'
function _accept-line() {
    if [[ $BUFFER == "." ]]; then
        BUFFER="source ~/.zshrc"
    fi
    zle .accept-line
} 

zle -N accept-line _accept-line

# ANTS fnctions etc
# Alternative for the following is Alt+.
# Another nifty shortcut is CTRL+r => quick command history
function mkcd() {
    mkdir -p $1 && cd $1
}
# ANTS added for clever CD called 'z'
. ~/bin/z/z.sh


# Get the current hour
current_hour=$(date +"%H")

# Determine the appropriate greeting based on the current hour
#echo
#if [ "$current_hour" -lt 12 ]; then
#    echo "Good Morning Tony"
#elif [ "$current_hour" -lt 18 ]; then
#    echo "Good Afternoon Tony"
#else
#    echo "Good Evening Tony"
#fi
#echo "There's beauty in a mind less bound by the parameters of perfection"
#echo "Live with the identity of the better future version of yourself"

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

export PATH="$PATH:/home/tony/.huff/bin"

export PATH="$PATH:/home/tony/.cyfrin/bin"

[ -f "/home/tony/.ghcup/env" ] && . "/home/tony/.ghcup/env" # ghcup-env

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

export PATH="/home/tony/.local/share/solana/install/active_release/bin:$PATH"

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
