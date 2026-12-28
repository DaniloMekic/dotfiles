# Emacs

Emacs is configured to run in daemon mode as a service managed by `systemd`. See `mod/emacs.sh`.

Connecting to Emacs server is routed via `emacs()` Bash function that invokes `emacsclient` with true colors inside `tmux`. See `cfg/Bash/bashrc.sh`.

## Keybindings

| Sequence | Command | Action |
| --- | --- | --- |
| `C-x C-c` | `save-buffers-kill-terminal` | Close Emacs |
| `C-x C-f` | `find-file` | Find (open) a file |
| `C-x C-s` | `save-buffer` | Save the buffer |
| `C-x b` | `switch-to-buffer` | Switch buffer |
| `C-x k` | `kill-buffer` | Kill (close) a buffer |
| `C-x C-b` | `list-buffer` | Display all open buffers |
| `C-x C-x` | `save-buffers-kill-terminal` | Exit Emacs |
| `ESC ESC ESC` | `keyboard-escape-quit` | Quit out of prompt, regions, prefix arguments and return to just one window |
| `C-/` | `undo` | Undo changes |
| `C-x d` | `dired` | Launch Dired, the directory editor |
| `C-a` | `move-beginning-of-line` | Move cursor to the beginning of the current line |
| `C-e` | `move-end-of-line` | Move cursor to the end of the current line |

### Window Management

| Sequence | Command | Action |
| --- | --- | --- |
| `C-x 0` | `delete-window` | Delete active window |
| `C-x 1` | `delete-other-windows` | Delete other windows |
| `C-x 2` | `split-window-below` | Split window below |
| `C-x 3` | `split-window-right` | Split window right |
| `C-x o` / `M-o` | `other-window` | Switch active window |
