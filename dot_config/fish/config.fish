set -x XDG_CONFIG_HOME "$HOME/.config"

fish_add_path "$HOME/.local/bin"
fish_add_path "$HOME/bin"
fish_add_path "/opt/homebrew/bin"
fish_add_path "/home/linuxbrew/.linuxbrew/bin"
fish_add_path "/usr/local/bin"

set -x HOMEBREW_NO_ANALYTICS 1
set -x EDITOR "nvim"

function sops-secret
    set -l regex '^(data|stringData)$'
    sops --in-place --encrypt --encrypted-regex $regex $argv
end