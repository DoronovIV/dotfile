#!/usr/bin/env bash

root=$(dirname "$BASH_SOURCE")

wttrfetch() {
  logo="$root/logo.txt"
  trixie="$root/trixie.txt"
  forecast="$HOME/.config/wttrfetch/forecast.txt"

  cp $trixie $logo
  echo $'\n' >>$logo
  cat $forecast >>$logo

  fastfetch

  >$logo
}
