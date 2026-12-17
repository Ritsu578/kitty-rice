#!/usr/bin/env sh
# Instala el rice de la terminal (kitty + fastfetch + saludo de fish) en ~/.config.
# Hace copia de seguridad de lo que ya exista en ~/.config/rice-backup-FECHA.
set -e
HERE="$(cd "$(dirname "$0")" && pwd)"
CFG="${XDG_CONFIG_HOME:-$HOME/.config}"
BK="$CFG/rice-backup-$(date +%Y%m%d-%H%M%S)"

for cmd in kitty fastfetch fish; do
    command -v "$cmd" >/dev/null 2>&1 || echo "AVISO: no tienes '$cmd' instalado (mira el README)."
done
fc-list 2>/dev/null | grep -qi "nerd" || echo "AVISO: no veo ninguna fuente Nerd Font (los iconos saldran como cuadros)."

backup() { [ -e "$1" ] || return 0; mkdir -p "$BK"; cp -a "$1" "$BK/"; }

mkdir -p "$CFG/kitty" "$CFG/fastfetch" "$CFG/fish"
backup "$CFG/kitty/kitty.conf"; backup "$CFG/kitty/wallpaper-colors.conf"
backup "$CFG/fastfetch"; backup "$CFG/fish/config.fish"

cp "$HERE/kitty/kitty.conf" "$HERE/kitty/wallpaper-colors.conf" "$CFG/kitty/"
cp -r "$HERE/fastfetch/." "$CFG/fastfetch/"
cp "$HERE/fish/config.fish" "$CFG/fish/config.fish"

echo "Listo. Copia de seguridad (si había algo): $BK"
echo "Abre una kitty nueva y ejecuta: fish   (o pon fish como shell)."
echo "Transparencia y esquinas redondeadas: ver extras/picom.conf (opcional)."
