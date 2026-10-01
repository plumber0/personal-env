# Minimal powerline-style prompt using Zsh's built-in Git integration.
# No Fish, prompt framework, or external Git plugin is required.
autoload -Uz vcs_info add-zsh-hook
zstyle ':vcs_info:git:*' formats '%b'

_dev_env_prompt() {
    vcs_info
    local branch="${vcs_info_msg_0_//\%/%%}"
    local display_path="$PWD"
    local -a path_parts
    local i

    if [[ "$PWD" == "$HOME" || "$PWD" == "$HOME/"* ]]; then
        display_path="~${PWD#$HOME}"
    fi
    path_parts=("${(@s:/:)display_path}")
    for (( i = 1; i < ${#path_parts}; i++ )); do
        [[ -n "${path_parts[i]}" ]] && path_parts[i]="${path_parts[i][1]}"
    done
    display_path="${(j:/:)path_parts}"
    display_path="${display_path//\%/%%}"

    PROMPT='%K{#454758}%F{white} '"$display_path"' %f'
    if [[ -n "$branch" ]]; then
        PROMPT+='%K{#8ccf94}%F{#454758}%F{#202330} '"$branch"' %f'
        PROMPT+='%k%F{#8ccf94}%f '
    else
        PROMPT+='%k%F{#454758}%f '
    fi
}
add-zsh-hook precmd _dev_env_prompt
