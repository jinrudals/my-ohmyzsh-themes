ZSH_THEME_EXIT_CODE="%(?..%{$fg_bold[red]%}✘%?%{$reset_color%} )"
ZSH_THEME_EXIT_STATUS="%(?.%{$fg[blue]%}->%{$fg_bold[blue]%} %#.%{$fg[red]%}->%{$fg_bold[red]%} %#)%{$reset_color%}"

PROMPT=$'
%{$fg_bold[green]%}%n@%m %{$fg[blue]%}%D{[%H:%M:%S]} %{$reset_color%}%{$fg[white]%}[%~]%{$reset_color%} $(git_prompt_info)\
${ZSH_THEME_EXIT_CODE}${ZSH_THEME_EXIT_STATUS} '

ZSH_THEME_GIT_PROMPT_PREFIX="%{$fg[green]%}["
ZSH_THEME_GIT_PROMPT_SUFFIX="]%{$reset_color%}"
ZSH_THEME_GIT_PROMPT_DIRTY=" %{$fg[red]%}*%{$fg[green]%}"
ZSH_THEME_GIT_PROMPT_CLEAN=""
