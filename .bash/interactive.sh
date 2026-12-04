# Personal interactive Bash setup, sourced by ~/.bashrc after its guard.
# Use the terminal for local pinentry. Do not replace a forwarded SSH agent.
if [ -t 0 ]; then
    GPG_TTY=$(tty) && export GPG_TTY
fi
case ${SSH_AUTH_SOCK:-} in
    /tmp/ssh*) ;;
    *)
        if [[ -z ${SSH_AUTH_SOCK:-} || ( -z ${SSH_CONNECTION:-} && -z ${SSH_CLIENT:-} ) ]] &&
           command -v gpgconf >/dev/null 2>&1; then
            if _gpg_ssh_socket=$(gpgconf --list-dirs agent-ssh-socket) &&
               [[ -n $_gpg_ssh_socket ]] && gpgconf --launch gpg-agent; then
                export SSH_AUTH_SOCK="$_gpg_ssh_socket"
            fi
            unset _gpg_ssh_socket
        fi
        ;;
esac

if [[ -x /opt/homebrew/bin/brew || $(uname -s) == Darwin ]]; then
    if ! shopt -oq posix && [[ -r /opt/homebrew/etc/profile.d/bash_completion.sh ]]; then
        . /opt/homebrew/etc/profile.d/bash_completion.sh
    elif [[ -r /usr/local/etc/bash_completion ]]; then
        . /usr/local/etc/bash_completion
    fi
fi
[[ ! -r $HOME/.bash/git-prompt.sh ]] || . "$HOME/.bash/git-prompt.sh"

# Interactive tool managers and completion belong here, not in ~/.profile.
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
[[ ! -s $NVM_DIR/nvm.sh ]] || . "$NVM_DIR/nvm.sh"
[[ ! -s $NVM_DIR/bash_completion ]] || . "$NVM_DIR/bash_completion"
[[ ! -s $HOME/lib/google-cloud-sdk/completion.bash.inc ]] || . "$HOME/lib/google-cloud-sdk/completion.bash.inc"
if [[ -s $HOME/.sdkman/bin/sdkman-init.sh ]]; then
    export SDKMAN_DIR="${SDKMAN_DIR:-$HOME/.sdkman}"
    . "$SDKMAN_DIR/bin/sdkman-init.sh"
fi
[[ ! -s $HOME/.rvm/scripts/rvm ]] || . "$HOME/.rvm/scripts/rvm"
_openclaw_completion="${OPENCLAW_STATE_DIR:-$HOME/.openclaw}/completions/openclaw.bash"
[[ ! -r $_openclaw_completion ]] || . "$_openclaw_completion"
unset _openclaw_completion
export BASH_SILENCE_DEPRECATION_WARNING=1

# Leave IDEs and OpenClaw's own PTY alone; manual tmux is always available.
if command -v tmux >/dev/null 2>&1; then
    if [[ -t 0 && -t 1 && -z ${TMUX:-} && ${TERM:-} != screen &&
          -z ${TERM_PROGRAM:-} && -z ${TERMINAL_EMULATOR:-} && -z ${OPENCLAW_TERMINAL:-} ]]; then
        tmux new -A -s "$USER"
    elif [[ ( -z ${SSH_CLIENT:-} || -z ${SSH_TTY:-} ) && -r /var/run/motd.dynamic ]]; then
        cat /var/run/motd.dynamic
    fi
fi
alias tmx='tmux new -A -s "$USER"'
