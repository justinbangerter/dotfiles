export PATH="$HOME/bin:$HOME/.local/bin:$PATH";
export PATH="$HOME/go/bin:$PATH";
export PATH="$HOME/.pyenv/shims:$PATH";

export PYLINTRC="$HOME/.pylintrc";
export SSH_ASKPASS=ssh-askpass

if command -v ssh-agent >/dev/null 2>&1; then
  if ! pgrep -u $USER ssh-agent > /dev/null; then
    ssh-agent > ~/.ssh-agent-env;
  fi
  [ -f ~/.ssh-agent-env ] && eval $(<~/.ssh-agent-env) > /dev/null
fi

[ -r ~/.path ] && . ~/.path
[ -r ~/.exports ] && . ~/.exports
[ -r ~/.profile ] && . ~/.profile
[ -r ~/.bashrc ] && . ~/.bashrc

if [[ -z $DISPLAY ]] && [[ $(tty) = /dev/tty1 ]]; then
  case "$(tty)" in
    /dev/tty1) exec startx ;;
    /dev/tty2) exec dbus-run-session sway --unsupported-gpu ;;
  esac
fi

