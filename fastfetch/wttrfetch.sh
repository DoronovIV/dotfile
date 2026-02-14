#!/usr/bin/env bash

root=$(dirname "$BASH_SOURCE")

wttrfetch() {
  logo="$root/logo/logo.txt"
  wttr="$root/logo/wttr.txt"
  wttr_lock="$root/logo/wttr-lock.txt"
  trixie="$root/logo/trixie.txt"

  if [ -s $wttr_lock ]; then
    cat $wttr_lock >$wttr
  fi

  curl -sSL https://wttr.in/Rostov-on-Don?0FQ --http1.1 >$wttr_lock &

  cp $trixie $logo
  echo $'\n' >>$logo

  if [ -s $wttr ]; then
    cat $wttr >>$logo
  fi

  fastfetch

  >$logo
}
