# keys file
[ -f $HOME/.keys ] && source $HOME/.keys

# If not running interactively, don't do anything
case "$-" in *i*) ;; *) return;; esac

# don't put duplicate lines or lines starting with space in the history.
HISTCONTROL=ignoreboth
shopt -s histappend
HISTSIZE=1000
HISTFILESIZE=2000
shopt -s checkwinsize

shopt -s nocaseglob;
shopt -s cdspell;

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

#[[ -r $rvm_path/scripts/completion ]] && . $rvm_path/scripts/completion

if [ -f /usr/bin/mint-fortune ]; then /usr/bin/mint-fortune; fi
command -v ssh-add >/dev/null 2>&1 && ssh-add -l >/dev/null || echo "No Agent Identities"
#source /usr/share/chruby/chruby.sh
#chruby ruby-2.4.1
#source /usr/share/chruby/auto.sh
#if [ -n "$BASH_VERSION" ] || [ -n "$ZSH_VERSION" ]; then
#  source /usr/share/gem_home/gem_home.sh
#fi

# * ~/.extra can be used for other settings you don’t want to commit.
for file in ~/.{bash_prompt,aliases,functions,extra}; do
	[ -r "$file" ] && [ -f "$file" ] && source "$file";
done;
unset file;


# Enable some Bash 4 features when possible, autocd + recursive glob
for option in autocd globstar; do shopt -s "$option" 2> /dev/null; done;

# Add tab completion for SSH hostnames based on ~/.ssh/config, ignoring wildcards
[ -e "$HOME/.ssh/config" ] && complete -o "default" -o "nospace" -W "$(grep "^Host" ~/.ssh/config | grep -v "[?*]" | cut -d " " -f2 | tr ' ' '\n')" scp sftp ssh;

[[ -s "$HOME/.rvm/scripts/rvm" ]] && source "$HOME/.rvm/scripts/rvm"


