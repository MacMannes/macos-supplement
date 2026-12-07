#!/bin/bash

source ${ROOT_DIR}/colors.sh
source ${ROOT_DIR}/functions.sh

if [[ -x "${HOME}/.cargo/bin/rustup" ]]; then
    msg "rust already installed"
else
    msg "installing rust"
    # PATH is managed in dotfiles, so don't let rustup edit shell profiles
    run bash -c "curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --no-modify-path"
fi
