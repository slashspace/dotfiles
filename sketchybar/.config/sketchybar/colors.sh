#!/bin/bash

export TRANSPARENT=0x00000000

# Linkarzu. WHITE is the primary label, GREY is the inactive one.
# SketchyBar reads this file when it starts. plugins/appearance-watch.py reloads the bar when macOS posts an appearance change.
if defaults read -g AppleInterfaceStyle >/dev/null 2>&1; then
  export WHITE=0xffffffff
  export GREY=0xffb7bfce
  export RED=0xfff16c75
  export GREEN=0xff37f499
  export BLUE=0xff04d1f9
  export YELLOW=0xfff1fc79
  export ORANGE=0xff987afb
  export MAGENTA=0xfffca6ff
  export PURPLE=0xffa48cf2
  export BG1=0x603d3d3d
  export BG2=0x601f1f1f
  export BAR_COLOR=0xcc0a0a0a
  export GRAPH_BORDER_COLOR=0xff525252
  export POPUP_BORDER_COLOR=$WHITE
else
  export WHITE=0xff1c2128
  export GREY=0xff5c6672
  export RED=0xffc44550
  export GREEN=0xff0c7a40
  export BLUE=0xff0c6e88
  export YELLOW=0xff8a6400
  export ORANGE=0xff5b3fd4
  export MAGENTA=0xffa832a0
  export PURPLE=0xff5b3fd4
  export BG1=0x60e0e6ee
  export BG2=0x60e4e9ef
  export BAR_COLOR=0xcceef1f5
  export GRAPH_BORDER_COLOR=0xffc9d1db
  export POPUP_BORDER_COLOR=0xffc9d1db
fi

export BATTERY_1=$GREEN
export BATTERY_2=$YELLOW
export BATTERY_3=$YELLOW
export BATTERY_4=$ORANGE
export BATTERY_5=$RED

export BAR_BORDER_COLOR=$BG2
export BACKGROUND_1=$BG1
export BACKGROUND_2=$BG2
export ICON_COLOR=$WHITE
export LABEL_COLOR=$WHITE
