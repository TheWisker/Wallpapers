#!/bin/bash
# <===========================================================>

#   ███████╗██╗   ██╗███╗   ███╗██╗     ██╗███╗   ██╗██╗  ██╗
#   ██╔════╝╚██╗ ██╔╝████╗ ████║██║     ██║████╗  ██║██║ ██╔╝
#   ███████╗ ╚████╔╝ ██╔████╔██║██║     ██║██╔██╗ ██║█████╔╝
#   ╚════██║  ╚██╔╝  ██║╚██╔╝██║██║     ██║██║╚██╗██║██╔═██╗
#   ███████║   ██║   ██║ ╚═╝ ██║███████╗██║██║ ╚████║██║  ██╗
#   ╚══════╝   ╚═╝   ╚═╝     ╚═╝╚══════╝╚═╝╚═╝  ╚═══╝╚═╝  ╚═╝

# <===========================================================>
#                      @Author: TheWisker
# <===========================================================>
#        Symlinks wallpapers to /usr/share/wallpapers
# <===========================================================>
#  [Variables] Paths:
# <===========================================================>
SRC_PATH="$(cd "$(dirname "$0")/../wallpapers" && pwd)"
DST_PATH="/usr/share/wallpapers"
# <===========================================================>
#  [Functional] Symlink:
# <===========================================================>
#  Link files from source to destination
# <===========================================================>
link_files() {
    local src="$1" dest="$2"
    # Check if source directory exists
    [[ -d "$src" ]] || { echo "Source directory '${src}' does not exist!"; return 1; }
    # Create destination directory if it doesn't exist
    [[ -d "$dest" ]] || { echo "Creating directory '${dest}'..."; sudo mkdir -p "$dest"; }
    echo "Symlinking wallpapers to '${dest}'..."
    # Loop through files in source directory
    for file in "$src"/*; do
        local filename="$(basename "$file")"
        local target="${dest}/${filename}"
        # Skip if not an image
        [[ $(file --mime-type -b "$file") == image/* ]] || continue
        # Link the file
        echo -n "> Linking '${filename}'... "
        sudo ln -sf "$file" "$target" && echo "[OK]" || echo "[FAIL]"
    done
}
# <===========================================================>
#  [Sequential] Symlink:
# <===========================================================>
#  Link wallpapers
# <===========================================================>
link_files "$SRC_PATH" "$DST_PATH"
# <===========================================================>
echo "Symlink operation finished successfully!"
# <===========================================================>
exit 0
# <===========================================================>