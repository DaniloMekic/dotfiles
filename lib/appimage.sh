################################################################################
# Include guard
# https://en.wikipedia.org/wiki/include_guard
if [[ -n "${_LIB_APPIMAGE_SOURCED:-}" ]]; then
    return
fi
_LIB_APPIMAGE_SOURCED=true

################################################################################

APPIMAGES_HOME="$HOME/AppImages"

# Download an AppImage, install its icons, and link it into ~/.local/bin
# Usage: appimage::install <url> <bin-name>
appimage::install() {
    local url="$1"
    local appimage_file_path="$APPIMAGES_HOME/${url##*/}"
    local bin_name="$2"

    if run::is_dry; then
        log::info "[dry-run] install AppImage $url as $HOME/.local/bin/$bin_name"
        return
    fi

    # The file name contains the version, so an existing file is this exact release
    # net::download only creates the final file after a complete download
    if [[ -f "$appimage_file_path" ]]; then
        log::info "AppImage already downloaded: $appimage_file_path"
    else
        net::download "$url" "$appimage_file_path"
    fi

    chmod +x -- "$appimage_file_path"

    # A missing icon shouldn't stop the AppImage from being linked
    appimage::_install_icons "$appimage_file_path" \
        || log::error "No icon installed from $appimage_file_path, continuing without it"

    fs::symlink "$appimage_file_path" "$HOME/.local/bin/$bin_name"

    log::info "AppImage deployed: $appimage_file_path"
}

# Install the icons an AppImage's desktop entries use, without running the app
#
# Icon names come from the Icon= keys of the AppImage's .desktop files, so only icons
# the app actually shows in launchers are copied, not its whole icon tree.
# Files go to $ICONS_HOME, keeping their <theme>/<size>/<context>/ layout.
#
# Steps:
#   1. Extract usr/share/icons/ and the .desktop files into a temp directory
#      The .desktop file usually sits at the AppImage root, some ship it in usr/share/applications/
#   2. Read the Icon= names with xdg::desktop_icon_names
#   3. Copy the matching icons with icon::install
#
# The AppImage must already be executable. This function doesn't change the
# caller's file; appimage::install does chmod +x before calling it.
# Dry run is handled by the caller, appimage::install
#
# Returns 1 when extraction fails, or when the AppImage has no .desktop file,
# no Icon= key, or none of the named icons
#
# NOTE: --appimage-extract doesn't start the app, but it DOES run the AppImage's
# embedded runtime as your user. It's not a passive archive read, so only use
# this on AppImages you trust
#
# Body in ( ... ) instead of { ... }: it runs in a subshell, so cd, shopt,
# and the EXIT trap are local to this function. The trap removes the temp
# directory on every way out, including a set -e abort
#
# USAGE:
# appimage::_install_icons <executable-appimage>
#
# EXAMPLE:
# appimage::_install_icons "$APPIMAGES_HOME/qbittorrent-5.2.4_x86_64.AppImage"
#   extracts qbittorrent's .desktop file, reads Icon=qbittorrent, and installs e.g.
#   ~/.local/share/icons/hicolor/128x128/apps/qbittorrent.png
appimage::_install_icons() (
    local appimage
    appimage="$(realpath -- "$1")" || return 1

    # Don't change the caller's file, appimage::install already made it executable
    if [[ ! -f "$appimage" || ! -x "$appimage" ]]; then
        log::error "$appimage is not an executable file"
        return 1
    fi

    local tmp
    tmp="$(mktemp -d)" || return 1
    # Single quotes: $tmp expands when the trap fires, inside this subshell
    trap 'rm -rf -- "$tmp"' EXIT

    # https://docs.appimage.org/user-guide/run-appimages.html#extract-the-contents-of-an-appimage
    #
    # ./<file>.AppImage --appimage-help
    # AppImage options:
    #   --appimage-extract [<pattern>]  Extract content from embedded filesystem image
    #                                   If pattern is passed, only extract matching files
    #   --appimage-help                 Print this help
    #
    #   Patterns are matched with fnmatch(3), FNM_FILE_NAME | FNM_LEADING_DIR:
    #   * doesn't cross /, and a matching directory extracts everything below it.
    #   A pattern without a match extracts nothing and still succeeds.
    #
    #   `--appimage-extract` writes to `./squashfs-root` in the CWD
    #   The cd is local to this subshell
    cd -- "$tmp" || return 1
    "$appimage" --appimage-extract 'usr/share/icons/*' >/dev/null || return 1
    "$appimage" --appimage-extract '*.desktop' >/dev/null || return 1
    "$appimage" --appimage-extract 'usr/share/applications/*.desktop' >/dev/null || return 1

    local root="$tmp/squashfs-root"

    # The .desktop file usually sits at the AppImage root, some ship it in usr/share/applications
    # nullglob: a pattern without a match disappears, instead of reaching sed as a literal path
    shopt -s nullglob
    local -a desktop_files=("$root"/*.desktop "$root"/usr/share/applications/*.desktop)
    if ((${#desktop_files[@]} == 0)); then
        log::error "No .desktop file in $appimage"
        return 1
    fi

    local -a icon_names
    mapfile -t icon_names < <(xdg::desktop_icon_names "${desktop_files[@]}")
    if ((${#icon_names[@]} == 0)); then
        log::error "No Icon= key in the .desktop files of $appimage"
        return 1
    fi

    icon::install "$root/usr/share/icons" "${icon_names[@]}" || {
        log::error "None of the icons (${icon_names[*]}) found in $appimage"
        return 1
    }
)
