# Rice de terminal (kitty + fastfetch + fish)

Qué incluye
- `kitty/kitty.conf` – opacidad 0.85, margen interior de 10 px, zoom con Ctrl +/-.
- `kitty/wallpaper-colors.conf` – paleta de colores (generada a partir del fondo de pantalla).
- `fastfetch/` – módulos con cajas "Hardware/Software Information", iconos Nerd Font y logos PNG
  (`logos-alineados/` es lo que usa el saludo; `logos/` son los originales).
- `fish/config.fish` – al abrir la terminal muestra fastfetch con un logo aleatorio (solo en kitty).
- `extras/picom.conf` – (opcional) compositor: esquinas redondeadas y sombras. La transparencia
  de kitty solo se ve si hay compositor (picom en X11).

Requisitos (Arch/CachyOS)
    sudo pacman -S kitty fastfetch fish ttf-meslo-nerd ttf-nerd-fonts-symbols noto-fonts
Otras distros: instala los equivalentes. Sin una Nerd Font los iconos salen rotos.

Instalar
    ./install.sh
Hace copia de seguridad de lo existente en ~/.config/rice-backup-FECHA. Luego abre una kitty nueva.

Notas
- `fish/config.fish` carga la config de CachyOS si existe (prompt "pure" y alias). En otra distro
  se omite sola y fish usará su prompt por defecto.
- Para usar fish como shell: `chsh -s /usr/bin/fish`.
- Los colores no cambian solos: en tu PC original los genera un script del tema al cambiar el fondo.

Imágenes del logo
- Incluye 11 stickers de personajes de anime, con fondo transparente, como logo de fastfetch. El arte pertenece a su
  creador/a (la marca de agua es suya): se incluye solo como ejemplo de decoración personal.
- Para usar las tuyas, pon tus PNG en `~/.config/fastfetch/logos-alineados/`; se elige una al azar.
