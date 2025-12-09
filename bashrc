# ~/.bashrc: executed by bash(1) for non-login shells.
# ------------------------------------------------------------
# ⚙️ Version Basile André – propre, commentée et Docker-safe
# ------------------------------------------------------------
# But :
#  - Fournir un environnement de travail complet (proxy, git, nvm, Angular)
#  - Ne rien exécuter en mode non-interactif (évite de bloquer Docker)
#  - Éviter toute duplication ou écriture dans ~/.bashrc à chaque session

# ------------------------------------------------------------
# 🔹 Section standard Ubuntu (inchangée)
# ------------------------------------------------------------
case $- in
    *i*) ;;
      *) return;;
esac

HISTCONTROL=ignoreboth
shopt -s histappend
HISTSIZE=1000
HISTFILESIZE=2000
shopt -s checkwinsize

# Prompt et couleurs
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# Couleurs et alias
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
fi

alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# Complétion Bash standard
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# =====================================================
# 🧩 Configuration personnelle – sécurisée pour Docker
# =====================================================
if [ -t 1 ]; then  # seulement pour un terminal interactif

  # ----------------------------------------------------
  # 🌐 Configuration du proxy réseau RIE
  # ----------------------------------------------------
  if ping -c 1 -W 2 pfrie-std.proxy.e2.rie.gouv.fr &> /dev/null; then
      export http_proxy="http://pfrie-std.proxy.e2.rie.gouv.fr:8080"
      export https_proxy="http://pfrie-std.proxy.e2.rie.gouv.fr:8080"
      export ftp_proxy="http://pfrie-std.proxy.e2.rie.gouv.fr:8080"
      export no_proxy="localhost,127.0.0.1,10.*,100.*,192.168.*,172.16.*,172.17.*,172.18.*,172.19.*,172.2*,172.30.*,172.31.*"
      echo "🌐 Proxy activé"
  else
      unset http_proxy https_proxy ftp_proxy no_proxy
      echo "⚡ Proxy non disponible, connexion directe"
  fi

  # ----------------------------------------------------
  # 🧭 Configuration automatique du proxy Git
  # ----------------------------------------------------
  if [ -x ~/git-proxy-scripts/proxy_auto.sh ]; then
      ~/git-proxy-scripts/proxy_auto.sh &
  fi

    export PATH="$HOME/.pyenv/bin:$PATH"
    eval "$(pyenv init -)"
    eval "$(pyenv virtualenv-init -)"


  # ----------------------------------------------------
  # ⚙️ NVM (Node Version Manager)
  # ----------------------------------------------------
  export NVM_DIR="$HOME/.nvm"
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
  [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

  # ----------------------------------------------------
  # 🅰️ Angular CLI – cache et autocomplétion
  # ----------------------------------------------------
  export NG_PERSISTENT_BUILD_CACHE_PATH=/tmp/angular-cache

  if command -v ng &> /dev/null; then
      source <(ng completion script)
  fi

fi  # ← Fin du bloc interactif

