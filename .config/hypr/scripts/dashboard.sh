#!/bin/bash
kitty --class dash-fetch -e bash -c "fastfetch; read" &
sleep 0.3
kitty --class dash-cava -e cava &
sleep 0.3
sleep 0.3
kitty --class dash-btop -e btop &
sleep 0.3
kitty --class dash-anim -e env CACA_DRIVER=ncurses cacademo &
sleep 0.3
kitty --class dash-matrix -o font_size=8 -o font_family="Noto Sans CJK JP" -o foreground=#cba6f7 -o color2=#6c3f8f -o color10=#cba6f7 -e /home/bingus/.cargo/bin/matrixfall --stream-color "203,166,247" --leading-entity-color "245,194,231" --stream-color-gradient-factor 0.5 --fps 25 &
