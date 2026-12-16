################################################################################
# Include guard
# https://en.wikipedia.org/wiki/include_guard
if [[ -n "${_MOD_R_SOURCED:-}" ]]; then
    return
fi
_MOD_R_SOURCED=true

################################################################################
# R
# https://www.r-project.org/
# https://en.wikipedia.org/wiki/R_(programming_language)

r::provision() {
    log::info "Provisioning R"

    pkg::pacman r

    Rscript - <<'EOF'
options(warn = 2)                       # treat warnings as errors, so failed installs stop the script

lib <- Sys.getenv("R_LIBS_USER")
dir.create(lib, recursive=TRUE, showWarnings=FALSE)

install.packages(
    c("languageserver", "lintr", "styler"),
    lib=lib,
    repos="https://cloud.r-project.org",
    Ncpus=parallel::detectCores()
)
EOF

    log::info "R provisioned"
}

r::deploy() {
    log::info "Deploying R config"
}
