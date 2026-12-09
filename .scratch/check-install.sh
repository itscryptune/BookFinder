#!/usr/bin/env bash
set -e

# install_home=$(mktemp -d "$PWD/.scratch/install.XXXXXX")
# HOME="$install_home" bash install.sh --local bin/bookfinder
# "$install_home/.local/bin/bookfinder" --version  

stage_home=$(mktemp -d "$PWD/.scratch/install-stage.XXXXXX")
HOME="$stage_home" bash install.sh --local bin/bookfinder
"$stage_home/.local/bin/bookfinder" --version  


printf 'Test installation: %s\n' "$stage_home"