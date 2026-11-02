#!/usr/bin/env python3

# SketchyBar timer engine: one-shot timers, a stopwatch, arbitrary
# label:seconds sequences, and named workflows (pomodoro, deep work,
# sit/stand) with per-phase icons, label colors, and done sounds.
#
# Integration points:
# - writes the countdown into the "timer" bar item (icon + label)
# - drives JankyBorders: glow(...) during the last seconds of a countdown
#   and for a few seconds after it finishes, then always restores
#   BORDER_NORMAL. Keep BORDER_NORMAL in sync with
#   borders/.config/borders/bordersrc — if you change the border config
#   there while a timer is running, the restore will override it once.

import os
import signal
import subprocess
import sys
import time
from datetime import datetime
from pathlib import Path


HERE = Path(__file__).resolve().parent
VENV_PATH = HERE / ".venv"
REQUIREMENTS_PATH = HERE / "requirements.txt"


def ensure_venv():
    # The timer only uses the standard library, so no venv is needed.
    return


# define colours (Eldritch purples):
PURPLE = str("0xffa48cf2")
MAGENTA = str("0xfff265b5")
GREEN = str("0xff2fe08f")

DEFAULT_ICON = "\uf2f2"  # Nerd Font stopwatch, matches items/timer.sh

# JankyBorders integration — keep BORDER_NORMAL in sync with bordersrc:
BORDER_NORMAL = str("gradient(top_left=0xff37f499,bottom_right=0xfff265b5)")
BORDER_GLOW = str("glow(0xfff265b5)")
URGENT_COLOR_SECONDS = 60  # label turns magenta this close to the end
URGENT_BORDER_SECONDS = 10  # border glows and the icon blinks this close
GLOW_HOLD_SECONDS = 4  # the glow lingers this long after time is up

# Workflows: each phase is label / seconds / icon / label color / done sound.
TOMATO = "\U0001F345"
COFFEE = "\u2615"
LAPTOP = "\U0001F4BB"
STANDING = "\U0001F9CD"

WORKFLOWS = {
    "pomodoro": [
        {"label": "Focus", "secs": 1500, "icon": TOMATO, "color": PURPLE, "sound": "Glass"},
        {"label": "Break", "secs": 300, "icon": COFFEE, "color": GREEN, "sound": "Tink"},
    ],
    "deep": [
        {"label": "Focus", "secs": 3120, "icon": TOMATO, "color": PURPLE, "sound": "Glass"},
        {"label": "Break", "secs": 1020, "icon": COFFEE, "color": GREEN, "sound": "Tink"},
    ],
    "sitstand": [
        {"label": "Sit", "secs": 1800, "icon": LAPTOP, "color": PURPLE, "sound": "Glass"},
        {"label": "Stand", "secs": 600, "icon": STANDING, "color": GREEN, "sound": "Tink"},
    ],
}

PID_FILE = "/tmp/sketchybar_timer.pid"
READY_FILE = "/tmp/sketchybar_timer.ready"
STANDING_SEQUENCE_STOP_HOUR = 20


# main function:
def main(argv):
    ensure_venv()
    if len(argv) < 2:
        print_usage()
        sys.exit(1)

    command = argv[1]

    if command == "stop":
        stop_running(clear_label=True)
        return

    seconds = None
    phases = None

    if command == "timer" and len(argv) == 3:
        try:
            seconds = int(argv[2])
        except ValueError:
            print_usage()
            sys.exit(1)
    elif command == "sequence" and len(argv) == 3:
        try:
            phases = parse_sequence(argv[2])
        except ValueError as error:
            print(error, file=sys.stderr)
            print_usage()
            sys.exit(1)
    elif command == "workflow" and len(argv) == 3:
        if argv[2] not in WORKFLOWS:
            print("Unknown workflow: " + argv[2], file=sys.stderr)
            print_usage()
            sys.exit(1)
        phases = [dict(phase) for phase in WORKFLOWS[argv[2]]]
    elif command != "stopwatch" or len(argv) != 2:
        print_usage()
        sys.exit(1)

    stop_running(clear_label=False)
    set_timer_item(label="", icon=DEFAULT_ICON, icon_color=PURPLE)
    write_pid()
    setup_signal_handlers()

    # set start time:
    start_time = int(time.time())

    if command == "stopwatch":
        stopwatch(start_time)
        return

    if command == "timer":
        # set end time:
        end_time = start_time + seconds

        # start countdown:
        count_down(start_time, end_time, "Timer")

        # finish message, sound, and glow hold:
        if is_current_process():
            remove_pid_file()
            finish_one_shot()
        return

    if phases:
        run_sequence(phases)
        return


def print_usage():
    print(
        "Usage: timer.py stopwatch|timer <seconds>"
        "|sequence <label:seconds,...>|workflow <%s>|stop"
        % "|".join(WORKFLOWS),
        file=sys.stderr,
    )


def parse_sequence(sequence):
    phases = []

    for phase in sequence.split(","):
        label, separator, seconds = phase.partition(":")

        if not separator or not label.strip():
            raise ValueError("Invalid sequence phase: " + phase)

        try:
            duration = int(seconds)
        except ValueError as error:
            raise ValueError("Invalid sequence duration: " + phase) from error

        if duration <= 0:
            raise ValueError("Sequence duration must be greater than zero: " + phase)

        phases.append(
            {
                "label": label.strip(),
                "secs": duration,
                "icon": None,
                "color": PURPLE,
                "sound": "Blow",
            }
        )

    if not phases:
        raise ValueError("Sequence must include at least one phase")

    return phases


def setup_signal_handlers():
    signal.signal(signal.SIGTERM, handle_exit)
    signal.signal(signal.SIGINT, handle_exit)


def handle_exit(signum, frame):
    # A newer timer instance (or an explicit kill) took over: never leave
    # the border stuck in glow mode.
    set_border(BORDER_NORMAL)
    remove_pid_file()
    sys.exit(0)


def write_pid():
    try:
        os.remove(READY_FILE)
    except FileNotFoundError:
        pass
    with open(PID_FILE, "w", encoding="utf-8") as pid_file:
        pid_file.write(str(os.getpid()))


def read_pid():
    try:
        with open(PID_FILE, "r", encoding="utf-8") as pid_file:
            return int(pid_file.read().strip())
    except (FileNotFoundError, ValueError):
        return None


def remove_pid_file():
    if is_current_process():
        try:
            os.remove(READY_FILE)
        except FileNotFoundError:
            pass
        try:
            os.remove(PID_FILE)
        except FileNotFoundError:
            pass


def is_process_running(pid):
    try:
        os.kill(pid, 0)
        return True
    except OSError:
        return False


def is_current_process():
    return read_pid() == os.getpid()


def _ancestor_pids():
    """All ancestor pids of this process — never kill these, because a
    wrapper shell that merely mentions "timer.py" in its own command line
    would otherwise match the scan below."""
    pids = set()
    pid = os.getpid()
    for _ in range(20):
        result = subprocess.run(
            ["ps", "-o", "ppid=", "-p", str(pid)],
            capture_output=True,
            check=False,
            text=True,
        )
        try:
            pid = int(result.stdout.strip())
        except ValueError:
            break
        if pid <= 1:
            break
        pids.add(pid)
    return pids


def stop_running(clear_label):
    # Kill every other timer.py process instead of trusting the pid file:
    # the file can go stale when instances race each other, and any orphan
    # would keep overwriting the bar label.
    me = os.getpid()
    protected = _ancestor_pids() | {me}
    victims = []
    result = subprocess.run(
        ["ps", "-axo", "pid=,command="],
        capture_output=True,
        check=False,
        text=True,
    )
    for line in result.stdout.splitlines():
        if "timer.py" not in line or "python" not in line:
            continue
        try:
            pid = int(line.strip().split(None, 1)[0])
        except (IndexError, ValueError):
            continue
        if pid not in protected:
            victims.append(pid)

    for pid in victims:
        try:
            os.kill(pid, signal.SIGTERM)
        except ProcessLookupError:
            pass

    for _ in range(10):
        if not any(is_process_running(pid) for pid in victims):
            break
        time.sleep(0.1)

    for pid in victims:
        if is_process_running(pid):
            try:
                os.kill(pid, signal.SIGKILL)
            except ProcessLookupError:
                pass

    try:
        os.remove(PID_FILE)
    except FileNotFoundError:
        pass
    try:
        os.remove(READY_FILE)
    except FileNotFoundError:
        pass

    if clear_label:
        set_border(BORDER_NORMAL)
        reset_item()


def stopwatch(start_time):
    while True:
        current_time = int(time.time())
        delta = current_time - start_time

        set_timer_item(
            label="Timer: " + format_seconds(delta),
            color=PURPLE,
            icon=DEFAULT_ICON,
            icon_color=PURPLE,
        )

        time.sleep(1)


def run_sequence(phases):
    standing = is_standing_sequence(phases)

    while is_current_process():
        for index, phase in enumerate(phases):
            start_time = int(time.time())
            end_time = start_time + phase["secs"]

            count_down(
                start_time,
                end_time,
                phase["label"],
                color_normal=phase["color"],
                icon=phase["icon"],
                icon_color=phase["color"],
            )

            if not is_current_process():
                return

            next_label = phases[(index + 1) % len(phases)]["label"]
            finish_phase(phase["sound"], next_label)

            if standing and is_after_standing_sequence_cutoff():
                set_border(BORDER_NORMAL)
                reset_item()
                remove_pid_file()
                return


def is_standing_sequence(phases):
    labels = {phase["label"].strip().lower() for phase in phases}
    return "sit" in labels or "stand" in labels


def is_after_standing_sequence_cutoff():
    return datetime.now().hour >= STANDING_SEQUENCE_STOP_HOUR


def next_action_message(label):
    normalized_label = label.strip().lower()

    if normalized_label == "stand":
        return "Standup!!"

    if normalized_label == "sit":
        return "Sit Down!!"

    if normalized_label == "break":
        return "Focus!!"

    if normalized_label == "focus":
        return "Break!!"

    return "Time Up!"


def count_down(start_time, end_time, label, color_normal=PURPLE, icon=None, icon_color=None):
    glowed = False
    delta = end_time - start_time

    while delta > 1:
        current_time = int(time.time())
        delta = end_time - current_time

        # magenta when the end is close:
        color = MAGENTA if delta <= URGENT_COLOR_SECONDS else color_normal

        kwargs = {}
        if icon:
            kwargs["icon"] = icon
            kwargs["icon_color"] = icon_color
            # blink the phase icon once the border starts glowing:
            if delta <= URGENT_BORDER_SECONDS:
                kwargs["icon_drawing"] = delta % 2 == 0

        if delta <= URGENT_BORDER_SECONDS and not glowed:
            set_border(BORDER_GLOW)
            glowed = True

        set_timer_item(label + ": " + format_seconds(delta), color, **kwargs)

        time.sleep(1)


def set_border(style):
    subprocess.run(["borders", "active_color=" + style], check=False)


def set_timer_item(label=None, color=None, icon=None, icon_color=None, icon_drawing=None):
    args = ["sketchybar", "--set", "timer"]

    if label is not None:
        args.append("label=" + label)

    if color:
        args.append("label.color=" + color)

    if icon:
        args.append("icon=" + icon)

    if icon_color:
        args.append("icon.color=" + icon_color)

    if icon_drawing is not None:
        args.append("icon.drawing=" + ("on" if icon_drawing else "off"))

    subprocess.run(args, check=True)
    if is_current_process() and not os.path.exists(READY_FILE):
        with open(READY_FILE, "w", encoding="utf-8") as ready_file:
            ready_file.write(str(os.getpid()))


def reset_item():
    set_timer_item(label="", color=PURPLE, icon=DEFAULT_ICON, icon_color=PURPLE)


def play(sound, repeats):
    for _ in range(repeats):
        subprocess.run(
            ["afplay", f"/System/Library/Sounds/{sound}.aiff"], check=False
        )


def finish_one_shot():
    set_timer_item(label="Time Up!", color=MAGENTA)
    play("Blow", 2)
    time.sleep(GLOW_HOLD_SECONDS)
    set_border(BORDER_NORMAL)
    reset_item()


def finish_phase(sound, next_label):
    set_timer_item(label=next_action_message(next_label), color=MAGENTA)
    play(sound, 1)
    # let the glow linger, then restore without blocking the next phase:
    subprocess.Popen(
        ["/bin/bash", "-c",
         f"sleep {GLOW_HOLD_SECONDS}; borders active_color='{BORDER_NORMAL}'"],
        start_new_session=True,
    )


def format_seconds(seconds):
    output = ""

    # 3600sec -> 01:00:00
    if seconds >= 3600:
        for duration in (3600, 60, 1):
            output += str(seconds // duration).zfill(2) + ":"
            seconds = seconds % duration

    # 3599sec -> 59:59
    else:
        for duration in (60, 1):
            output += str(seconds // duration).zfill(2) + ":"
            seconds = seconds % duration

    return output.rstrip(":")


if __name__ == "__main__":
    try:
        main(sys.argv)
    finally:
        remove_pid_file()
