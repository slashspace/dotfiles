# Dotfiles dependency bundle.
# Run: brew bundle --file=~/dotfiles/Brewfile

# Taps for formulae/casks not in homebrew-core
tap "FelixKratz/formulae"
tap "nikitabobko/tap"

# Core: required for stow and shell
brew "git"
brew "lazygit"
brew "stow"
brew "fzf"
brew "fd"
brew "ripgrep"

# Shell / prompt
brew "starship"
brew "sheldon"
brew "eza"
brew "bat"
brew "zoxide"
brew "fastfetch"
brew "mactop"

# Editor / agents
brew "neovim"
brew "tree-sitter-cli" # nvim-treesitter (main) builds every parser with `tree-sitter build`
brew "opencode"
brew "tldr"
tap "bjarneo/cliamp"
brew "bjarneo/cliamp/cliamp"

# File manager
brew "yazi"

# Helpers
brew "jq"
brew "switchaudio-osx"
brew "just"
brew "git-delta"
brew "dust"
brew "cargo-binstall"
brew "imagemagick" # Neovim's snacks.image converts non-PNG pictures with magick

# MCP / Python tooling
brew "uv" # includes uvx for running Python MCP servers

# Desktop (macOS)
brew "sketchybar"
brew "borders" # JankyBorders: window focus borders (FelixKratz/formulae)
cask "nikitabobko/tap/aerospace"

# GUI apps
# Rex has no cask: download it from https://superlogical.com/rex/download
cask "alt-tab"
cask "localsend"
cask "squirrel-app"
cask "font-symbols-only-nerd-font" # icon glyphs for eza, yazi, starship
# zed and karabiner-elements are installed outside Homebrew on this machine; kept for fresh installs
cask "karabiner-elements"
cask "zed"
