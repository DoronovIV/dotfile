#!/usr/bin/env bash

nekoray() {
  sudo $HOME/software/nekoray/nekobox >/dev/null 2>&1 &
}

brave() {
  brave-browser >/dev/null 2>&1 &
}

picom_restart() {
  pkill picom && picom --backend glx --config ~/.config/picom/picom.conf -b
}
