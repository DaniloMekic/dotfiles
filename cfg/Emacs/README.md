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
| `ESC ESC ESC` | `keyboard-escape-quit` | Quit / abort |
| `C-/` | `undo` | Undo changes |
| `C-x d` | `dired` | Launch Dired, the directory editor |

### Cursor Movement

| Sequence | Command | Action |
| --- | --- | --- |
| `C-f` | `forward-char` | Move cursor forward one character |
| `C-b` | `backward-char` | Move cursor backward one character |
| `C-n` | `next-line` | Move cursor to the next line |
| `C-p` | `previous-line` | Move cursor to the previous line |
| `M-f` | `forward-word` | Move cursor forward one word |
| `M-b` | `backward-word` | Move cursor backward one word |
| `C-a` | `move-beginning-of-line` | Move cursor to the beginning of the line |
| `C-e` | `move-end-of-line` | Move cursor to the end of the current line |
| `M-a` | `backward-sentence` | Move cursor to the beginning of the sentence |
| `M-e` | `forward-sentence` | Move cursor to the end of the sentence |
| `M-<` | `beginning-of-buffer` | Move cursor to the beginning of the buffer |
| `M->` | `end-of-buffer` | Move cursor to the end of the buffer |
| `M-g g` | `goto-line` | Jump to a specific line number |
| `M-i` | `tab-to-tab-stop` | Advance cursor position to the next tab stop |

### Scrolling & Viewport

| Sequence | Command | Action |
| --- | --- | --- |
| `C-v` | `scroll-up-command` | Scroll down one full screen |
| `M-v` | `scroll-down-command` | Scroll up one full screen |
| `C-l` | `recenter-top-bottom` | Cycle current line position between center, top, and bottom of window |
| `C-S-v` | `View-scroll-half-page-forward` | Scroll down half a page (custom binding) |
| `M-V` | `View-scroll-half-page-backward` | Scroll up half a page (custom binding) |

### Searching

| Sequence | Command | Action |
| --- | --- | --- |
| `C-s` | `isearch-forward` | Search forward |
| `C-r` | `isearch-backward` | Search backward |
| `C-s C-s` | `isearch-repeat-forward` | Search forward for the last search text again |
| `C-M-s` | `isearch-forward-regexp` | Search forward using a regular expression |
| `C-M-r` | `isearch-backward-regexp` | Search backward using a regular expression |
| `M-s .` | `isearch-forward-symbol-at-point` | Search for the symbol under the cursor |
| `M-s o` | `occur` | List all matching lines in a separate window |
| `C-x p g` | `project-find-regexp` | Search in all files of the project |
| `M-%` | `query-replace` | Replace from the cursor onward, confirming each match |
| `C-M-%` | `query-replace-regexp` | Same as `M-%`, using a regular expression |

While a search is active:

| Sequence | Command | Action |
| --- | --- | --- |
| `C-s` | `isearch-repeat-forward` | Jump to the next match |
| `C-r` | `isearch-repeat-backward` | Jump to the previous match |
| `RET` | `isearch-exit` | Stop searching and stay at the match |
| `C-g` | `isearch-abort` | Cancel and return to where the search started |
| `C-w` | `isearch-yank-word-or-char` | Add the next word at the cursor to the search text |
| `M-e` | `isearch-edit-string` | Edit the search text |
| `M-p` / `M-n` | `isearch-ring-retreat` / `isearch-ring-advance` | Previous / next search text from history |
| `M-s c` | `isearch-toggle-case-fold` | Toggle case sensitivity |
| `M-s r` | `isearch-toggle-regexp` | Toggle regular expression search |
| `M-s o` | `isearch-occur` | List all lines matching the current search |
| `M-%` | `isearch-query-replace` | Replace the current search text |

### Window Management

| Sequence | Command | Action |
| --- | --- | --- |
| `C-x 0` | `delete-window` | Delete active window |
| `C-x 1` | `delete-other-windows` | Delete other windows |
| `C-x 2` | `split-window-below` | Split window below |
| `C-x 3` | `split-window-right` | Split window right |
| `C-x o` / `M-o` | `other-window` | Switch active window |
| `C-x 4 f` | `find-file-other-window` | Open a file in another window (also `C-x 4 C-f`) |
| `C-x 4 b` | `switch-to-buffer-other-window` | Switch to an existing buffer in another window |
| `C-x 4 d` | `dired-other-window` | Open a Dired directory buffer in another window |
| `C-x 4 C-o` | `display-buffer` | Show a buffer in another window without moving focus there |
| `C-x 4 r` | `find-file-read-only-other-window` | Open a file read-only in another window |
| `C-x 4 c` | `clone-indirect-buffer-other-window` | Clone the current buffer into another window |
| `C-x 4 a` | `add-change-log-entry-other-window` | Add a change log entry in another window |
| `C-x 4 .` | `find-tag-other-window` | Jump to a tag in another window |
| `C-x 4 0` | `kill-buffer-and-window` | Kill the current buffer and close its window |
