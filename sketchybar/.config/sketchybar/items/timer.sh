#!/usr/bin/env bash

sketchybar --add event reset_timer

timer=(
  script="${PLUGIN_DIR}/reset_timer.sh"
  icon=""
  icon.color="$PURPLE"
  popup.height=28
  click_script="sketchybar --set timer popup.drawing=toggle"
)

stopwatch=(
  click_script="sketchybar --set timer popup.drawing=toggle ; python3 ${PLUGIN_DIR}/timer.py stopwatch"
  label="SW Mode"
)

stop=(
  click_script="sketchybar --set timer popup.drawing=toggle ; python3 ${PLUGIN_DIR}/timer.py stop"
  label="Stop"
)

custom=(
  click_script="sketchybar --set timer popup.drawing=toggle ; ${PLUGIN_DIR}/custom_timer.sh"
  label="Custom"
)

workflow_pomodoro=(
  click_script="sketchybar --set timer popup.drawing=toggle ; python3 ${PLUGIN_DIR}/timer.py workflow pomodoro"
  label="🍅 Pomodoro 25+5"
)

workflow_deep=(
  click_script="sketchybar --set timer popup.drawing=toggle ; python3 ${PLUGIN_DIR}/timer.py workflow deep"
  label="🧠 Deep 52+17"
)

workflow_sitstand=(
  click_script="sketchybar --set timer popup.drawing=toggle ; python3 ${PLUGIN_DIR}/timer.py workflow sitstand"
  label="🧍 Sit 30+10"
)

preset0=(
  click_script="sketchybar --set timer popup.drawing=toggle ; python3 ${PLUGIN_DIR}/timer.py timer 60"
  label="1 min"
)

preset1=(
  click_script="sketchybar --set timer popup.drawing=toggle ; python3 ${PLUGIN_DIR}/timer.py timer 300"
  label="5 min"
)

preset2=(
  click_script="sketchybar --set timer popup.drawing=toggle ; python3 ${PLUGIN_DIR}/timer.py timer 600"
  label="10 min"
)

preset3=(
  click_script="sketchybar --set timer popup.drawing=toggle ; python3 ${PLUGIN_DIR}/timer.py timer 900"
  label="15 min"
)

preset4=(
  click_script="sketchybar --set timer popup.drawing=toggle ; python3 ${PLUGIN_DIR}/timer.py timer 1500"
  label="25 min"
)

preset5=(
  click_script="sketchybar --set timer popup.drawing=toggle ; python3 ${PLUGIN_DIR}/timer.py timer 1800"
  label="30 min"
)

preset6=(
  click_script="sketchybar --set timer popup.drawing=toggle ; python3 ${PLUGIN_DIR}/timer.py timer 2700"
  label="45 min"
)

preset7=(
  click_script="sketchybar --set timer popup.drawing=toggle ; python3 ${PLUGIN_DIR}/timer.py timer 3600"
  label="60 min"
)

sketchybar --add item timer left \
  --set timer "${timer[@]}" \
  --subscribe timer reset_timer \
  --add item timer.stopwatch popup.timer \
  --set timer.stopwatch "${stopwatch[@]}" \
  --add item timer.stop popup.timer \
  --set timer.stop "${stop[@]}" \
  --add item timer.custom popup.timer \
  --set timer.custom "${custom[@]}" \
  --add item timer.workflow_pomodoro popup.timer \
  --set timer.workflow_pomodoro "${workflow_pomodoro[@]}" \
  --add item timer.workflow_deep popup.timer \
  --set timer.workflow_deep "${workflow_deep[@]}" \
  --add item timer.workflow_sitstand popup.timer \
  --set timer.workflow_sitstand "${workflow_sitstand[@]}" \
  --add item timer.preset0 popup.timer \
  --set timer.preset0 "${preset0[@]}" \
  --add item timer.preset1 popup.timer \
  --set timer.preset1 "${preset1[@]}" \
  --add item timer.preset2 popup.timer \
  --set timer.preset2 "${preset2[@]}" \
  --add item timer.preset3 popup.timer \
  --set timer.preset3 "${preset3[@]}" \
  --add item timer.preset4 popup.timer \
  --set timer.preset4 "${preset4[@]}" \
  --add item timer.preset5 popup.timer \
  --set timer.preset5 "${preset5[@]}" \
  --add item timer.preset6 popup.timer \
  --set timer.preset6 "${preset6[@]}" \
  --add item timer.preset7 popup.timer \
  --set timer.preset7 "${preset7[@]}"
