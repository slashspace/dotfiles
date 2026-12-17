#!/usr/bin/env python3
"""Generate every tool's color file from a palette in theme/palettes/.

Usage:
  python3 theme/gen.py                # uses the only (or first) palette
  python3 theme/gen.py linkarzu       # explicit theme name
  python3 theme/gen.py --list         # list available palettes

Each generated file carries a "GENERATED" header. Edit the palette,
run this script, then commit the diff.
"""
import tomllib
import json
import os
import sys
import glob

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PALETTES_DIR = os.path.join(ROOT, "theme", "palettes")

HEADER = "# GENERATED from theme/palettes/ — edit the palette, run: python3 theme/gen.py\n"


def list_palettes():
    return sorted(
        os.path.splitext(os.path.basename(f))[0]
        for f in glob.glob(os.path.join(PALETTES_DIR, "*.toml"))
    )


def load(theme=None):
    available = list_palettes()
    if not available:
        sys.exit("No palettes found in theme/palettes/")
    if theme is None:
        theme = available[0] if len(available) == 1 else None
        if theme is None:
            sys.exit(f"Multiple palettes: {available}. Pick one: gen.py <name>")
    path = os.path.join(PALETTES_DIR, f"{theme}.toml")
    if not os.path.exists(path):
        sys.exit(f"Palette not found: {path}. Available: {available}")
    with open(path, "rb") as f:
        return tomllib.load(f)


def argb(hex_color, alpha="ff"):
    """#rrggbb -> 0xAARRGGBB (sketchybar / borders format)."""
    return f"0x{alpha}{hex_color.lstrip('#')}"


# ── target generators ──────────────────────────────────────────────────


def gen_colors_sh(p):
    a, n, u = p["ansi"], p["neutral"], p["ui"]
    lines = [
        HEADER,
        "#!/bin/bash",
        "export TRANSPARENT=0x00000000",
        f"export WHITE={argb(p['core']['fg'])}",
        f"export GREY={argb(n['400'])}",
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
        f"export GRAPH_BORDER_COLOR={argb(u['scrollbar'])}",
        "export ICON_COLOR=$WHITE",
        "export LABEL_COLOR=$WHITE",
        "export POPUP_BORDER_COLOR=$BLUE",
    ]
    return "\n".join(lines) + "\n"


def gen_mactop(p):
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
        "processListDim": "#7081d0",  # not in the palette; mactop-specific
        "processListSelected": p["core"]["bg"],
        "systemInfo": a["green"],
    }
    return json.dumps(d, indent=2) + "\n"


def gen_borders(p):
    return f"""{HEADER}#!/bin/bash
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


def gen_yazi(p):
    a, n, c = p["ansi"], p["neutral"], p["core"]
    return f"""{HEADER}# Transparent overall background, so the panel sits on the terminal.
[mgr]
cwd = {{ fg = "{a['cyan']}", bold = true }}
find_keyword = {{ fg = "{c['cursor']}", bold = true }}
find_position = {{ fg = "{a['blue']}", bold = true }}
marker_copied = {{ fg = "{a['green']}", bg = "{a['green']}" }}
marker_cut = {{ fg = "{a['red']}", bg = "{a['red']}" }}
marker_marked = {{ fg = "{a['cyan']}", bg = "{a['cyan']}" }}
marker_selected = {{ fg = "{a['yellow']}", bg = "{a['yellow']}" }}
count_copied = {{ fg = "{c['bg']}", bg = "{a['green']}" }}
count_cut = {{ fg = "{c['bg']}", bg = "{a['red']}" }}
count_selected = {{ fg = "{c['bg']}", bg = "{a['yellow']}" }}
border_style = {{ fg = "{n['600']}" }}
[tabs]
active = {{ fg = "{c['bg']}", bg = "{a['green']}", bold = true }}
inactive = {{ fg = "{n['400']}", bg = "{n['700']}" }}
[mode]
normal_main = {{ fg = "{c['bg']}", bg = "{a['green']}", bold = true }}
normal_alt = {{ fg = "{a['green']}", bg = "{n['700']}" }}
select_main = {{ fg = "{c['bg']}", bg = "{c['cursor']}", bold = true }}
select_alt = {{ fg = "{c['cursor']}", bg = "{n['700']}" }}
unset_main = {{ fg = "{c['bg']}", bg = "{a['red']}", bold = true }}
unset_alt = {{ fg = "{a['red']}", bg = "{n['700']}" }}
[filetype]
rules = [
    {{ name = "*", fg = "{n['400']}" }},
    {{ name = "*/", fg = "{a['cyan']}" }},
]
"""


def gen_starship(p):
    a, c, n = p["ansi"], p["core"], p["neutral"]
    return f"""{HEADER}# Prompt shape from the palette. Colors are the active theme.
format = \"\"\"
$hostname\\
$time\\
$directory\\
$git_branch\\
$git_status\\
$character
\"\"\"
[character]
success_symbol = '[❯❯❯❯](bold {a['green']})'
error_symbol = '[XXXX](bold {a['red']})'
vicmd_symbol = '[❮❮❮❮](bold {a['magenta']})'
[battery]
disabled = true
[gcloud]
disabled = true
[time]
style = 'bold {a['blue']}'
disabled = false
format = '\\[[[$time]($style)]\\] '
time_format = '%y/%m/%d'
[kubernetes]
disabled = true
[username]
disabled = true
[hostname]
ssh_only = true
format = '[$hostname](bold {a['green']}) '
[directory]
style = 'bold {a['cyan']}'
truncation_length = 0
truncate_to_repo = false
format = '[$path]($style) '
[git_branch]
style = 'bold {a['yellow']}'
format = '[$symbol$branch]($style) '
[git_status]
style = 'bold {a['red']}'
format = '([$all_status$ahead_behind]($style))'
[ruby]
detect_variables = []
detect_files = ['Gemfile', '.ruby-version']
"""


def gen_lazygit_theme_block(p):
    """Returns the YAML theme block for lazygit's config.yml."""
    a, n = p["ansi"], p["neutral"]
    entries = [
        ("activeBorderColor", [a["green"], "bold"]),
        ("inactiveBorderColor", [n["600"]]),
        ("searchingActiveBorderColor", [a["yellow"], "bold"]),
        ("optionsTextColor", [a["cyan"]]),
        ("selectedLineBgColor", [n["600"]]),
        ("inactiveViewSelectedLineBgColor", [n["700"]]),
        ("cherryPickedCommitFgColor", [a["green"]]),
        ("cherryPickedCommitBgColor", [n["700"]]),
        ("markedBaseCommitFgColor", [a["cyan"]]),
        ("markedBaseCommitBgColor", [n["700"]]),
        ("unstagedChangesColor", [a["red"]]),
        ("defaultFgColor", [p["core"]["fg"]]),
    ]
    lines = []
    for key, vals in entries:
        items = ", ".join(f'"{v}"' for v in vals)
        lines.append(f"    {key}:")
        for v in vals:
            lines.append(f"      - \"{v}\"")
    return "\n".join(lines)


def replace_in_file(path, marker, replacement):
    """Replace a marked block in a file."""
    with open(path) as f:
        src = f.read()
    import re
    pattern = re.escape(marker) + r".*?(?=\n\S|\Z)"
    new = re.sub(pattern, replacement, src, count=1, flags=re.DOTALL)
    if new != src:
        with open(path, "w") as f:
            f.write(new)


# ── nvim palette block (regex replace inside colorscheme.lua) ────────


def gen_nvim_palette(p):
    a, s, c, n, h = p["ansi"], p["syntax"], p["core"], p["neutral"], p["headings"]
    entries = [
        ("pink", a["magenta"]),
        ("green", a["green"]),
        ("cyan", a["cyan"]),
        ("purple", a["blue"]),
        ("yellow", a["yellow"]),
        ("orange", s["macro"]),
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
    body = "\n".join(f"\t\t\t\t{name} = \"{val}\"," for name, val in entries)
    return body.rstrip(",")


def patch_nvim(p):
    path = os.path.join(ROOT, "nvim/.config/nvim/lua/sethy/plugins/colorscheme.lua")
    with open(path) as f:
        src = f.read()
    block = gen_nvim_palette(p)
    import re
    pattern = r'(local c = \{\n)(.*?)(\n\s*\})'
    replacement = r'\1' + block.replace("\\", "\\\\") + r'\3'
    new = re.sub(pattern, replacement, src, count=1, flags=re.DOTALL)
    if new == src:
        print("  WARNING: nvim palette block not found or unchanged")
    with open(path, "w") as f:
        f.write(new)


# ── main ────────────────────────────────────────────────────────────────


def write(path, content):
    full = os.path.join(ROOT, path)
    os.makedirs(os.path.dirname(full), exist_ok=True)
    with open(full, "w") as f:
        f.write(content)
    print(f"  wrote {path} ({len(content)} bytes)")


def main():
    if "--list" in sys.argv:
        print("Available palettes:", ", ".join(list_palettes()))
        return
    theme = None
    for arg in sys.argv[1:]:
        if not arg.startswith("-"):
            theme = arg
    p = load(theme)
    theme_name = theme or list_palettes()[0]
    print(f"Generating from theme/palettes/{theme_name}.toml:")
    write("sketchybar/.config/sketchybar/colors.sh", gen_colors_sh(p))
    write("mactop/.mactop/theme.json", gen_mactop(p))
    write("borders/.config/borders/bordersrc", gen_borders(p))
    write("yazi/.config/yazi/theme.toml", gen_yazi(p))
    write("starship/.config/starship/starship.toml", gen_starship(p))
    patch_nvim(p)
    print("  patched nvim/.config/nvim/lua/sethy/plugins/colorscheme.lua")
    print("Done. Review with `git diff` and commit.")


if __name__ == "__main__":
    main()
