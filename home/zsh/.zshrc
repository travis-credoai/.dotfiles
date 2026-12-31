[ -d /opt/homebrew/bin ] && export PATH="/opt/homebrew/bin:$PATH"
export PATH="${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"

# append completions to fpath
fpath=(${ASDF_DATA_DIR:-$HOME/.asdf}/completions $fpath)
# initialise completions with ZSH's compinit
autoload -Uz compinit && compinit

(( $+commands[direnv] )) && eval "$(direnv hook zsh)"

# Run a command for a Claude Code `!` prompt: stderr merged into stdout and painted
# green, so it does not render in the theme's error color. Prints one line on failure.
hulk() {
  local unbuf=-l  # BSD sed line buffering; GNU sed spells it -u
  sed --version >/dev/null 2>&1 && unbuf=-u
  "$@" 2>&1 | sed $unbuf $'s/^/\e[38;5;76m/;s/$/\e[0m/'
  local rc=${pipestatus[1]}
  (( rc )) && print -u2 -- "✗ exit $rc: $*"
  return $rc
}
