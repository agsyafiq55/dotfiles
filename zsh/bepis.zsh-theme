# folder branch * 1 ❯
# The star means uncommitted changes. The number is the last command's error code.
# These are the terminal's own colours, so they follow kitty's light and dark modes.
PROMPT='%B%2~%b $(git_prompt_info)%(?..%F{red}%? )%F{red}❯%f '

ZSH_THEME_GIT_PROMPT_PREFIX='%F{8}'
ZSH_THEME_GIT_PROMPT_SUFFIX='%f '
ZSH_THEME_GIT_PROMPT_DIRTY=' %F{yellow}*'
ZSH_THEME_GIT_PROMPT_CLEAN=''
