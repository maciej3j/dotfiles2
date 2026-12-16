#!/usr/bin/env bash
# install/dotfiles.sh - deploy dotfiles by symlinking repo folders into $HOME.
# Existing files that are not our symlinks are moved to *.bak.<timestamp>.

# "source (relative to repo root)|target"
dotfile_links() {
    cat <<LIST
nvim|$HOME/.config/nvim
foot|$HOME/.config/foot
helix|$HOME/.config/helix
hypr|$HOME/.config/hypr
waybar|$HOME/.config/waybar
lazygit|$HOME/.config/lazygit
git|$HOME/.config/git
zsh|$HOME/.config/zsh
zsh/.zshenv|$HOME/.zshenv
omp/config.yml|$HOME/.omp/agent/config.yml
wallpapers|$HOME/.local/share/wallpapers
LIST
    local f
    for f in "$DOTFILES_ROOT"/bin/*; do
        [[ -f $f ]] && printf 'bin/%s|%s\n' "${f##*/}" "$HOME/.local/bin/${f##*/}"
    done
}

_link_one() {
    local src="$DOTFILES_ROOT/$1" dst="$2"
    if [[ -L $dst && $(readlink -f "$dst") == "$(readlink -f "$src")" ]]; then
        return 0
    fi
    if ((DRY_RUN)); then
        log "[dry-run] ln -s $src $dst"
        return 0
    fi
    mkdir -p "$(dirname "$dst")"
    if [[ -e $dst || -L $dst ]]; then
        local bak="$dst.bak.$(date +%Y%m%d%H%M%S)"
        warn "Backing up $dst -> $bak"
        mv "$dst" "$bak"
    fi
    ln -s "$src" "$dst"
    ok "linked $dst"
}

deploy_dotfiles_local() {
    step "Deploying dotfiles (symlinks from $DOTFILES_ROOT)"
    local line
    while IFS= read -r line; do
        _link_one "${line%%|*}" "${line#*|}" || return 1
    done < <(dotfile_links)
    ok "dotfiles deployed."
}

# Fresh-install path: the repo is already checked out, so just link it.
deploy_dotfiles() {
    deploy_dotfiles_local
}
