#!/usr/bin/env bash

set -eux

gen_common=(-size 630x360 xc: +noise Random -colorspace Gray)

gen_png() {
  local k="${1}"
  magick "${gen_common[@]}" -quality 100 "noise${k}.png"
}

gen_jpg() {
  local k="${1}"
  magick "${gen_common[@]}" -quality 6 "noise${k}.jpg"
  magick "noise${k}.jpg" -quality 100 "noise${k}.png"
  rm "noise${k}.jpg"
}

for i in $(seq 1 30) ; do
  case $((i % 2)) in
    0) gen_png "${i}" ;;
    1) gen_jpg "${i}" ;;
  esac
done
