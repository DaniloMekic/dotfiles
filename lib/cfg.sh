################################################################################
# Include guard
# https://en.wikipedia.org/wiki/include_guard
if [[ -n "${_LIB_CFG_SOURCED:-}" ]]; then
    return
fi
_LIB_CFG_SOURCED=true

################################################################################

# Symlink a file from cfg/ to a full destination path
cfg::link() {
    fs::symlink "$DOTFILES_HOME/cfg/$1" "$2"
}

# Copy a file from cfg/ to a full destination path
cfg::copy() {
    fs::copy "$DOTFILES_HOME/cfg/$1" "$2"
}

# Link every entry of an associative array: [path-relative-to-cfg]=destination
#
# Usage:
# cfg::link_map <name-of-associative-array>
#
# `local -n` makes _cfg_map a reference to the caller's array (nameref)
cfg::link_map() {
    local -n _cfg_map="$1"
    local src

    for src in "${!_cfg_map[@]}"; do
        cfg::link "$src" "${_cfg_map[$src]}"
    done
}

# Validate desktop entries from cfg/, link them into the user's applications
# directory, then refresh the desktop database once
#
# Desktop entries (.desktop files) tell launchers like fuzzel how to start an app:
# its name, command, icon, and the file types it opens.
# https://wiki.archlinux.org/title/Desktop_entries
# https://specifications.freedesktop.org/desktop-entry/latest/
#
# Needs desktop-file-utils, which provides:
#   desktop-file-validate               : Check a .desktop file against the specification
#   update-desktop-database             : Rebuild the MIME type cache from MimeType= keys
#
# A missing desktop-file-utils is a warning, not an error: the package is installed
# by desktop::provision, so a configs-only run (./bootstrap -c) on a fresh machine
# would otherwise stop the whole deploy here, and later modules would never run.
# An invalid .desktop file is still an error, since it's a bug in this repository.
#
# USAGE:
# cfg::desktop_entries <path-relative-to-cfg>...
#
# EXAMPLE:
# cfg::desktop_entries "qBittorrent/org.qbittorrent.qBittorrent.desktop"
#   links it to ~/.local/share/applications/org.qbittorrent.qBittorrent.desktop
cfg::desktop_entries() {
    local apps_dir="$DATA_HOME/applications"

    if ! command -v desktop-file-validate &>/dev/null; then
        log::warning "desktop-file-validate is not available; install the desktop-file-utils package"
        return 0
    fi

    local rel src
    for rel in "$@"; do
        src="$DOTFILES_HOME/cfg/$rel"
        if ! desktop-file-validate "$src"; then
            log::error "Desktop file $src is not valid"
            return 1
        fi
        fs::symlink "$src" "$apps_dir/${src##*/}"
    done

    run::cmd update-desktop-database "$apps_dir"
}
