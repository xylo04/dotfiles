# ~/.profile: executed by the command interpreter for login shells.
# This file is not read by bash(1), if ~/.bash_profile or ~/.bash_login
# exists.
# see /usr/share/doc/bash/examples/startup-files for examples.
# the files are located in the bash-doc package.

# the default umask is set in /etc/profile; for setting the umask
# for ssh logins, install and configure the libpam-umask package.
#umask 022

# User executables and tools; keep this file safe to source with POSIX sh.
_path_prepend() {
    [ -d "$1" ] || return 0
    case ":${PATH:-}:" in
        *:"$1":*) ;;
        *) PATH="$1${PATH:+:$PATH}" ;;
    esac
}

_path_prepend "$HOME/bin"
_path_prepend "$HOME/.local/bin"
_path_prepend "$HOME/go/bin"
_path_prepend "$HOME/.npm-global/bin"
_path_prepend "$HOME/lib/google-cloud-sdk/bin"

# macOS-only tools, when installed.
if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi
_path_prepend "$HOME/Library/Python/3.8/bin"
if [ -d "$HOME/Library/Android/sdk" ]; then
    export ANDROID_HOME="$HOME/Library/Android/sdk"
    _path_prepend "$ANDROID_HOME/emulator"
    _path_prepend "$ANDROID_HOME/platform-tools"
fi
if [ -d "$HOME/.rvm/bin" ]; then
    case ":${PATH:-}:" in
        *:"$HOME/.rvm/bin":*) ;;
        *) PATH="${PATH:+$PATH:}$HOME/.rvm/bin" ;;
    esac
fi
unset -f _path_prepend
export PATH
export EDITOR="${EDITOR:-vi}"
export GO111MODULE="${GO111MODULE:-on}"

if [ -z "${JAVA_HOME:-}" ] && command -v realpath >/dev/null 2>&1; then
    if _javac=$(command -v javac) && [ -f "$_javac" ]; then
        _javac=$(realpath "$_javac") && export JAVA_HOME="$(dirname "$(dirname "$_javac")")"
    fi
    unset _javac
fi

# if running bash
if [ -n "${BASH_VERSION:-}" ]; then
    # include .bashrc if it exists
    if [ -f "$HOME/.bashrc" ]; then
	. "$HOME/.bashrc"
    fi
fi
