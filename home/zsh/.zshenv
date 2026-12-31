# Read by every zsh, including non-interactive ones that Claude Code hooks spawn.
# Keep it to PATH and environment setup; no secrets.
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
export PATH="$HOME/.local/bin:$PATH"
