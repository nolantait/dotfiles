# DOCS: .zlogin and .zprofile do the same thing. They set the environment for
# login shells. The only difference is they just get loaded at different times.
#
# Shared user-facing environment variables live in .zshenv so every shell type
# sees them. Interactive-only variables live in .zsh/configs/environment.zsh,
# and /etc/profile plus PATH setup are handled in .zsh/configs/post/path.zsh.
# Keep this file for login-shell-only host and local overrides.
#
# WARN: Apple terminal initially opens both a login and an interactive shell even
# though you don't authenticate (i.e., enter login credentials). That’s why
# .zshrc will always be loaded. However, after the first terminal session, any
# subsequent shells that are opened are only interactive; thus .zprofile will
# not be loaded.

[[ -f "$HOME/.zprofile.host" ]] && source "$HOME/.zprofile.host"
[[ -f "$HOME/.zprofile.local" ]] && source "$HOME/.zprofile.local"
