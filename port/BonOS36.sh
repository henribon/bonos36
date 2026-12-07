#!/bin/bash
# BonOS36 como port do ArkOS: abre o launcher da pasta bonos36 (ao lado deste script).
# START > Voltar ao EmulationStation fecha o BonOS36 e devolve o console ao ES. Os jogos dos
# emuladores abrem com o mesmo comando, emulador e core que o ES usaria (es_systems.cfg).
DIR="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)/bonos36"
LOG=/roms/logs/bonos36.log
[ -d /roms/logs ] || LOG=/tmp/bonos36.log

sudo chmod 666 /dev/tty1 2>/dev/null
printf "\033c" > /dev/tty1 2>/dev/null

msg() {                                   # aviso no console de texto, sem depender do SDL
    printf "\033c\n\n  BonOS36\n\n  %s\n\n  Voltando ao EmulationStation...\n" "$1" > /dev/tty1 2>/dev/null
    echo "$(date '+%d/%m/%Y %H:%M:%S') $1" >> "$LOG" 2>/dev/null
    sleep 6
    printf "\033c" > /dev/tty1 2>/dev/null
}

[ -f "$DIR/omni_ui.py" ] || { msg "Pasta $DIR nao encontrada. Copie a pasta bonos36 para ports."; exit 1; }
command -v python3 >/dev/null || { msg "Este sistema nao tem python3."; exit 1; }
if ! python3 -c 'import ctypes
for n in ("libSDL2-2.0.so.0", "libSDL2_ttf-2.0.so.0", "libSDL2_image-2.0.so.0"):
    ctypes.CDLL(n)' 2>>"$LOG"; then
    msg "Faltam as bibliotecas SDL2 (SDL2, SDL2_ttf, SDL2_image)."
    exit 1
fi

export BON_PORT=1
bash "$DIR/launch-direct.sh" >> "$LOG" 2>&1
printf "\033c" > /dev/tty1 2>/dev/null
exit 0
