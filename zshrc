# Machine-local environment belongs in ~/.env, which is not part of this repo.
# Clear legacy overrides; explicit values in ~/.env can opt back in if needed.
unset ARCHFLAGS MSBuildSDKsPath
[[ -r "$HOME/.env" ]] && source "$HOME/.env"

# zsh keeps PATH/path tied together; unique arrays make re-sourcing idempotent.
typeset -U path fpath
typeset -a shell_paths
shell_paths=()
for shell_dir in "${(@s/:/)ZSH_EXTRA_PATH}" \
    "$HOME/.local/bin" "$HOME/.dotnet/tools" \
    "$HOME/.yarn/bin" "$HOME/.config/yarn/global/node_modules/.bin" \
    "${DOTNET_ROOT:-}" "${JAVA_HOME:+$JAVA_HOME/bin}" \
    "${MAVEN_HOME:+$MAVEN_HOME/bin}"; do
    [[ -n "$shell_dir" && -d "$shell_dir" ]] && shell_paths+=("$shell_dir")
done
path=("${shell_paths[@]}" "${path[@]}")
export PATH
unset shell_dir shell_paths

# Register optional local completions before Oh My Zsh initializes compinit.
for shell_dir in "${(@s/:/)ZSH_EXTRA_FPATH}"; do
    [[ -n "$shell_dir" && -d "$shell_dir" ]] && fpath=("$shell_dir" "${fpath[@]}")
done
unset shell_dir

export ZSH="${ZSH:-$HOME/.oh-my-zsh}"
export ZSH_TMUX_AUTOSTART=false
ZSH_THEME="robbyrussell"

# Reuse an existing SSH agent; otherwise the plugin caches one across shells.
# Identity names and platform-specific ssh-add flags are configured in ~/.env.
zstyle :omz:plugins:ssh-agent honor-existing yes
zstyle :omz:plugins:ssh-agent quiet yes
if [[ -n "${ZSH_SSH_IDENTITIES:-}" ]]; then
    zstyle :omz:plugins:ssh-agent identities "${(@s/:/)ZSH_SSH_IDENTITIES}"
fi
if [[ -n "${ZSH_SSH_ADD_ARGS:-}" ]]; then
    zstyle :omz:plugins:ssh-agent ssh-add-args "${(@z)ZSH_SSH_ADD_ARGS}"
fi

plugins=(aliases aws docker docker-compose dotenv git tmux)
if (( $+commands[ssh-agent] && $+commands[ssh-add] )); then
    plugins+=(ssh-agent)
fi
if [[ -f "${ZSH_CUSTOM:-$ZSH/custom}/plugins/zsh-completions/zsh-completions.plugin.zsh" ]]; then
    plugins+=(zsh-completions)
fi

if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
    source "$ZSH/oh-my-zsh.sh"
else
    autoload -Uz compinit
    compinit
fi

# Portable editor defaults; ~/.env can override them for this machine.
if [[ -z "${EDITOR:-}" ]]; then
    if (( $+commands[nvim] )); then
        EDITOR=nvim
    elif (( $+commands[vim] )); then
        EDITOR=vim
    else
        EDITOR=vi
    fi
fi
export EDITOR
export VISUAL="${VISUAL:-$EDITOR}"
export NVIM_APPNAME="${NVIM_APPNAME:-nvim-next}"
export REVIEW_BASE="${REVIEW_BASE:-master}"

if [[ -t 0 ]] && (( $+commands[tty] )); then
    export GPG_TTY="$(tty)"
fi
[[ -r "$HOME/.aliases" ]] && source "$HOME/.aliases"

# Optional language managers and virtual environment; skip absent installations.
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
[[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"
if (( $+functions[nvm] )); then
    nvm use --silent default >/dev/null 2>&1
fi
if [[ -n "${ZSH_PYTHON_VENV:-}" && -r "$ZSH_PYTHON_VENV/bin/activate" ]]; then
    source "$ZSH_PYTHON_VENV/bin/activate"
fi

nvim() {
    NVIM_APPNAME="${NVIM_APPNAME:-nvim-next}" command nvim "$@"
}
