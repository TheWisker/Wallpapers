#!/bin/bash
# <================================================================>

#    ██████╗ ███████╗███╗   ██╗███████╗██╗  ██╗ ██████╗ ██╗    ██╗
#   ██╔════╝ ██╔════╝████╗  ██║██╔════╝██║  ██║██╔═══██╗██║    ██║
#   ██║  ███╗█████╗  ██╔██╗ ██║███████╗███████║██║   ██║██║ █╗ ██║
#   ██║   ██║██╔══╝  ██║╚██╗██║╚════██║██╔══██║██║   ██║██║███╗██║
#   ╚██████╔╝███████╗██║ ╚████║███████║██║  ██║╚██████╔╝╚███╔███╔╝
#    ╚═════╝ ╚══════╝╚═╝  ╚═══╝╚══════╝╚═╝  ╚═╝ ╚═════╝  ╚══╝╚══╝

# <================================================================>
#                        @Author: TheWisker
# <================================================================>
#         Generate a showcase markdown file for wallpapers
# <================================================================>
#  Change to the script's directory
# <================================================================>
cd "$(dirname "${BASH_SOURCE[0]}")"
# <================================================================>
#  Directory to scan
# <================================================================>
WALLDIR="${1:-../wallpapers}"
# <================================================================>
#  Output file
# <================================================================>
SHOWCASE_FILE="${2:-../README}.md"
SHOWCASE_DIR="$(dirname "$SHOWCASE_FILE")"
# <================================================================>
#  Header for the README
# <================================================================>
echo "# Wallpapers" > "$SHOWCASE_FILE"
echo "" >> "$SHOWCASE_FILE"
echo "Personal collection of wallpapers curated over time for their visual appeal, mood, and artistic value." >> "$SHOWCASE_FILE"
echo "These images reflect a range of styles and inspirations I've found meaningful or aesthetically striking." >> "$SHOWCASE_FILE"
echo "" >> "$SHOWCASE_FILE"
echo "> **Disclaimer:** I do not own the rights to these wallpapers." >> "$SHOWCASE_FILE"
echo "> All credit goes to the original creators." >> "$SHOWCASE_FILE"
echo "" >> "$SHOWCASE_FILE"
# <================================================================>
#  Loop through all matching image files
# <================================================================>
find "$WALLDIR" -maxdepth 1 -type f -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" | sort | while read -r IMAGE; do
    # Get name of image
    IMAGE_NAME=$(basename "$IMAGE")
    # Add image to README
    echo "## ${IMAGE_NAME}" >> "$SHOWCASE_FILE"
    echo "![](./$(realpath --relative-to="$SHOWCASE_DIR" "$IMAGE"))" >> "$SHOWCASE_FILE"
    echo "" >> "$SHOWCASE_FILE"
    # Report progress
    echo "Added ${IMAGE_NAME} to README.md"
done
# <================================================================>
echo "SHOWCASE.md generated at: ${SHOWCASE_FILE}"
# <================================================================>