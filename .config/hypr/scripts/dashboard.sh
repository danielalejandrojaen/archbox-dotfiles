#!/bin/bash
kitty --class dash-fetch -e bash -c "fastfetch; read" &
sleep 0.3
kitty --class dash-cava -e cava &
sleep 0.3
kitty --class dash-bonsai -e cbonsai -l -i &
sleep 0.3
kitty --class dash-btop -e btop &
