# Emacs

Emacs is configured to run in daemon mode as a service managed by `systemd`. See `mod/emacs.sh`.

Connecting to Emacs server is routed via `emacs()` function that invokes `emacsclient` with true colors inside `tmux`. See `cfg/Bash/bashrc.sh`.
