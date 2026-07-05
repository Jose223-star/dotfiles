# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc
# ==========================================
# MIS ALIAS Y ATAJOS PERSONALIZADOS
# ==========================================

# 1. Mantenimiento del Sistema (Nobara)
alias actualizar="sudo dnf upgrade --refresh && flatpak update"
alias limpiar="sudo dnf autoremove && sudo dnf clean all"
alias sincronizar="sudo nobara-sync"

# 2. Navegación rápida
alias ..="cd .."
alias ...="cd ../.."
alias ll="ls -la --color=auto"

# 3. Flujo de Datos y Programación
alias py="python3"
alias activar="source venv/bin/activate"
alias jupyter-up="jupyter notebook"
alias codigo="antigravity" # Para abrir rápidamente tu agente de desarrollo

# 4. Docker (Contenedores rápidos)
alias dcu="docker compose up -d"
alias dcd="docker compose down"
alias dps="docker ps -a"

# 5. Git rápido
alias gs="git status"
alias ga="git add ."
alias gc="git commit -m"
alias gp="git push"
