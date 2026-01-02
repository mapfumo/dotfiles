
#PROMPT='[ $fg[red]%n@%m:%~$(git_prompt_info)$fg[yellow]$(rvm_prompt_info)$fg_bold[blue] ]$reset_color
# '

eval my_orange='$fg[202]'

PROMPT='$fg[white]%n $fg[red]@ $fg[white]%m $fg[red]in $fg[cyan]%~$(git_prompt_info)$fg[yellow]$(rvm_prompt_info)$fg_bold[blue]$fg[yellow]
 λ '

#PROMPT='$fg[cyan]%n $fg[blue]@ $fg[cyan]%m $fg[blue]in $fg[cyan]%~$(git_prompt_info)$fg[yellow]$(rvm_prompt_info)$fg_bold[blue]$fg[yellow]
#❯ '

# git theming
ZSH_THEME_GIT_PROMPT_PREFIX="$fg_bold[green]("
ZSH_THEME_GIT_PROMPT_SUFFIX=")"
ZSH_THEME_GIT_PROMPT_CLEAN="✔"
ZSH_THEME_GIT_PROMPT_DIRTY="✗"
