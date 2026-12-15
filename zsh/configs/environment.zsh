# Sets interactive-only environment variables.
# Shared variables belong in .zshenv so every shell type sees them.

export ERL_AFLAGS="-kernel shell_history enabled"
export EZA_STRICT=false
export FZF_DEFAULT_COMMAND="fd --type file --follow --hidden --color always --exclude .git"
export FZF_DEFAULT_OPTS="--multi --ansi"
export FZF_DEFAULT_OPTS_FILE=~/.fzfrc
