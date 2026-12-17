#!/usr/bin/env python3
"""Generate every tool's color file from theme/palette.toml.

Usage:  python3 theme/gen.py   (from the dotfiles repo root)

Each generated file carries a "GENERATED" header. Edit palette.toml,
run this script, then commit the diff.
"""
import tomllib
import json
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

HEADER = "# GENERATED from theme/palette.toml — edit there, run: python3 theme/gen.py\n"


def load():
    with open(os.path.join(ROOT, "theme", "palette.toml"), "rb") as f:
        return tomllib.load(f)


def argb(hex_color, alpha="ff"):
    """#rrggbb -> 0xAARRGGBB (sketchybar/borders use this format)."""
    return f"0x{alpha}{hex_color.lstrip('#')}"


def gen_colors_sh(p):
    """sketchybar/.config/sketchybar/colors.sh"""
    a, n = p["ansi"], p["neutral"]
    lines = [
        HEADER,
        "#!/bin/bash",
        f"export TRANSPARENT=0x00000000",
        f"export WHITE={argb(p['core']['fg'])}",
        f"export GREY={argb(a['red'], ) if False else argb(n['400'])}",
        f"export RED={argb(a['red'])}",
        f"export GREEN={argb(a['green'])}",
        f"export BLUE={argb(a['cyan'])}",
        f"export YELLOW={argb(a['yellow'])}",
        f"export ORANGE={argb(a['bright_black'])}",
        f"export MAGENTA={argb(a['magenta'])}",
        f"export PURPLE={argb(a['blue'])}",
        f"export BG1={argb(n['600'], '60')}",
        f"export BG2={argb(n['700'], '60')}",
        "export BATTERY_1=$GREEN",
        "export BATTERY_2=$YELLOW",
        "export BATTERY_3=$YELLOW",
        "export BATTERY_4=$ORANGE",
        "export BATTERY_5=$RED",
        f"export BAR_COLOR={argb(p['core']['bg'], 'cc')}",
        "export BAR_BORDER_COLOR=$BG2",
        "export BACKGROUND_1=$BG1",
        "export BACKGROUND_2=$BG2",
        f"export GRAPH_BORDER_COLOR={argb(p['ui']['scrollbar'])}",
        "export ICON_COLOR=$WHITE",
        "export LABEL_COLOR=$WHITE",
        "export POPUP_BORDER_COLOR=$BLUE",
        "export TRANSPARENT_LABEL={argb(p['core']['fg'], '50')}",
    ]
    return "\n".join(lines) + "\n"


def gen_mactop(p):
    """mactop/.mactop/theme.json"""
    a, s = p["ansi"], p["syntax"]
    d = {
        "foreground": s["comment"],
        "cpu": a["red"],
        "gpu": a["cyan"],
        "memory": a["green"],
        "ane": a["blue"],
        "bandwidth": a["magenta"],
        "network": a["bright_black"],
        "power": p["ui"]["warn"],
        "thunderbolt": p["core"]["cursor"],
        "processList": s["comment"],
        "processListDim": "#7081d0",
        "processListSelected": p["core"]["bg"],
        "systemInfo": a["green"],
    }
    return json.dumps(d, indent=2) + "\n"


def gen_borders(p):
    """borders/.config/borders/bordersrc"""
    return f"""{HEADER}#!/bin/bash
# JankyBorders. Active border is the linkarzu cursor color.
set -euo pipefail

options=(
    "style=round"
    "hidpi=on"
    "active_color={argb(p['core']['cursor'])}"
    "inactive_color=0x00000000"
    "width=8.0"
)

exec borders "${{options[@]}}"
"""


def gen_nvim_palette(p):
    """The `local c = {...}` block in nvim colorscheme.lua."""
    a, s, c, n, h = p["ansi"], p["syntax"], p["core"], p["neutral"], p["headings"]
    entries = [
        ("pink", a["magenta"]),
        ("green", a["green"]),
        ("cyan", a["cyan"]),
        ("purple", a["blue"]),
        ("yellow", a["yellow"]),
        ("orange", "#05ff23"),
        ("codeblock", p["ui"]["codeblock"]),
        ("red", s["number"]),
        ("comment", s["comment"]),
        ("bg", c["bg"]),
        ("error", a["red"]),
        ("warn", p["ui"]["warn"]),
        ("cursorline", c["cursorline"]),
        ("fg", c["fg"]),
        ("selection", c["selection"]),
        ("status", c["status"]),
        ("h1", h["1"]), ("h2", h["2"]), ("h3", h["3"]),
        ("h4", h["4"]), ("h5", h["5"]), ("h6", h["6"]),
        ("cursor", c["cursor"]),
        ("heading_fg", h["fg"]),
    ]
    body = "\n".join(f"\t\t\t{name} = \"{val}\"," for name, val in entries)
    return body.rstrip(",")


def replace_nvim_block(p):
    """Replace the palette block inside colorscheme.lua."""
    path = os.path.join(ROOT, "nvim/.config/nvim/lua/sethy/plugins/colorscheme.lua")
    with open(path) as f:
        src = f.read()
    block = gen_nvim_palette(p)
    # match from "local c = {" to the closing "}" at the same indent
    import re
    pattern = r'(local c = \{\n)(.*?)(\n\s*\})'
    replacement = r'\1' + block.replace("\\", "\\\\") + r'\3'
    new = re.sub(pattern, replacement, src, count=1, flags=re.DOTALL)
    if new == src:
        print("  WARNING: nvim palette block not found or unchanged")
    with open(path, "w") as f:
        f.write(new)


def write(path, content):
    full = os.path.join(ROOT, path)
    os.makedirs(os.path.dirname(full), exist_ok=True)
    with open(full, "w") as f:
        f.write(content)
    print(f"  wrote {path} ({len(content)} bytes)")


def main():
    p = load()
    print("Generating from theme/palette.toml:")
    write("sketchybar/.config/sketchybar/colors.sh", gen_colors_sh(p))
    write("mactop/.mactop/theme.json", gen_mactop(p))
    write("borders/.config/borders/bordersrc", gen_borders(p))
    replace_nvim_block(p)
    print("  patched nvim/.config/nvim/lua/sethy/plugins/colorscheme.lua")
    print("Done. Review with `git diff` and commit.")


if __name__ == "__main__":
    main()
