#!/usr/bin/env python3
"""Sleep until macOS changes appearance, then reload SketchyBar and wake shells.

Shells register a pid in ~/.local/state/appearance-clients. This process does
not poll.
"""

import ctypes
import fcntl
import os
import signal
import subprocess
from pathlib import Path

STATE = Path.home() / ".local" / "state"
PIDFILE = STATE / "appearance-watch.pid"
CLIENTS = STATE / "appearance-clients"
UTF8 = 0x08000100
DELIVER_IMMEDIATELY = 4


def running(pid):
    try:
        os.kill(pid, 0)
    except OSError:
        return False
    return True


def claim():
    STATE.mkdir(parents=True, exist_ok=True)
    lock = open(STATE / "appearance-watch.lock", "a+")
    try:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
    except BlockingIOError:
        raise SystemExit(0)
    # Hold the lock until this process exits.
    global _lock
    _lock = lock
    PIDFILE.write_text(str(os.getpid()))


def notify():
    subprocess.run(["sketchybar", "--reload"], check=False)
    if not CLIENTS.is_dir():
        return
    for entry in CLIENTS.iterdir():
        try:
            pid = int(entry.name)
        except ValueError:
            continue
        if not running(pid):
            entry.unlink(missing_ok=True)
            continue
        try:
            os.kill(pid, signal.SIGUSR1)
        except OSError:
            entry.unlink(missing_ok=True)


def main():
    claim()
    signal.signal(signal.SIGTERM, lambda *_: exit_watch())
    signal.signal(signal.SIGINT, lambda *_: exit_watch())

    cf = ctypes.CDLL("/System/Library/Frameworks/CoreFoundation.framework/CoreFoundation")
    cf.CFNotificationCenterGetDistributedCenter.restype = ctypes.c_void_p
    cf.CFStringCreateWithCString.argtypes = [ctypes.c_void_p, ctypes.c_char_p, ctypes.c_uint32]
    cf.CFStringCreateWithCString.restype = ctypes.c_void_p
    callback_type = ctypes.CFUNCTYPE(
        None, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p
    )
    cf.CFNotificationCenterAddObserver.argtypes = [
        ctypes.c_void_p,
        ctypes.c_void_p,
        callback_type,
        ctypes.c_void_p,
        ctypes.c_void_p,
        ctypes.c_int,
    ]
    cf.CFRunLoopRun.restype = None

    def on_change(_center, _observer, _name, _obj, _info):
        notify()

    # Keep the callback alive for the life of the process.
    global _callback
    _callback = callback_type(on_change)
    center = cf.CFNotificationCenterGetDistributedCenter()
    name = cf.CFStringCreateWithCString(None, b"AppleInterfaceThemeChangedNotification", UTF8)
    cf.CFNotificationCenterAddObserver(center, None, _callback, name, None, DELIVER_IMMEDIATELY)
    cf.CFRunLoopRun()


def exit_watch():
    PIDFILE.unlink(missing_ok=True)
    raise SystemExit(0)


if __name__ == "__main__":
    main()
