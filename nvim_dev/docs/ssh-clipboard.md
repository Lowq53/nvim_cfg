# Schowek Neovima przez SSH

## Zmiana

W `lua/tmp/cpy_linux.lua` provider OSC 52 dla sesji z `SSH_CONNECTION` obsługuje kopiowanie do lokalnego schowka. Wyłączyłem cache providera. Wklejanie przez OSC 52 jest wyłączone, bo provider czeka na odpowiedź terminala nawet 10 sekund. Jeśli terminal lub tmux jej nie zwraca, Neovim zawisa na komunikacie `Waiting for OSC 52 response`. Wklejaj przez akcję wklejania Kitty, która wysyła tekst bezpośrednio do terminala.

Poza SSH wybór pozostaje bez zmian: Wayland używa `wl-copy`/`wl-paste`, a X11 `xclip` lub `xsel`.

## Diagnostyka wykonana

Polecenia:

```sh
uname -a
cat /etc/os-release
env | sort | rg '^(SSH|DISPLAY|WAYLAND|TERM|TMUX|XDG_SESSION|SHELL|PATH)'
command -v nvim
nvim --version | head -3
for c in wl-copy wl-paste xclip xsel ssh tmux; do command -v "$c" || true; done
tmux show-options -g
tmux show-options -s
rg -n -i 'set-clipboard|allow-passthrough|clipboard|osc52|wl-copy|xclip' ~/.tmux.conf ~/.config/tmux ~/.config/kitty ~/.zshrc 2>/dev/null
```

Wykryte środowisko: Arch Linux, połączenie SSH, tmux 3.8 i Kitty. Dostępne były `wl-copy`, `wl-paste` i `xclip`; w bieżącej sesji brakowało `WAYLAND_DISPLAY`, więc gałąź Wayland nie zostałaby wybrana. W konfiguracji tmux znaleziono `set-clipboard on` oraz `allow-passthrough on`.

## Walidacja

Sprawdziłem źródło providera Neovima: jego funkcja wklejania czeka na odpowiedź terminala do 10 sekund. Próba uruchomienia Neovima w trybie headless do inspekcji providera zakończyła się błędem zapisu pliku ShaDa, ponieważ środowisko diagnostyczne ma katalog stanu tylko do odczytu. Późniejszy komunikat użytkownika potwierdził brak odpowiedzi OSC 52 w sesji Kitty/tmux, więc provider SSH nie czeka już przy wklejaniu. Nie przeprowadzono testu kopiowania w interaktywnej sesji SSH.
