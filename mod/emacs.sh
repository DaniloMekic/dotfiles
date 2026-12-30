################################################################################
# Include guard
# https://en.wikipedia.org/wiki/include_guard
if [[ -n "${_MOD_EMACS_SOURCED:-}" ]]; then
    return
fi
_MOD_EMACS_SOURCED=true

################################################################################
# Docs
# https://wiki.archlinux.org/title/Emacs

emacs::provision() {
    log::info "Provisioning Emacs"

    toolchain::git
    toolchain::c
    toolchain::rust
    toolchain::tex

    pkg::pacman emacs-wayland

    # basedpyright-bin                  : Python LSP server
    pkg::aur basedpyright-bin
}

emacs::deploy() {
    log::info "Deploying Emacs config"
    cfg::link "Emacs/init.el" "$CONFIG_HOME/emacs/init.el"
    cfg::link "Emacs/modules" "$CONFIG_HOME/emacs/modules"
}

emacs::enable_service() {
    log::info "Enabling Emacs user service"
    run::cmd systemctl --user enable --now emacs.service
    log::info "Emacs user service enabled"
}
