#!/bin/bash
# <==============================================================>

#   ██╗    ██╗ █████╗ ██╗     ██╗      ██████╗ ██████╗ ████████╗
#   ██║    ██║██╔══██╗██║     ██║     ██╔═══██╗██╔══██╗╚══██╔══╝
#   ██║ █╗ ██║███████║██║     ██║     ██║   ██║██████╔╝   ██║
#   ██║███╗██║██╔══██║██║     ██║     ██║   ██║██╔═══╝    ██║
#   ╚███╔███╔╝██║  ██║███████╗███████╗╚██████╔╝██║        ██║
#    ╚══╝╚══╝ ╚═╝  ╚═╝╚══════╝╚══════╝ ╚═════╝ ╚═╝        ╚═╝

# <==============================================================>
#                       @Author: TheWisker
# <==============================================================>
#        Convert, resize and compress wallpapers in place
# <==============================================================>
#  Change to the script's directory
# <==============================================================>
cd "$(dirname "${BASH_SOURCE[0]}")"
# <==============================================================>
#  Directory to scan
# <==============================================================>
WALLDIR="${1:-../wallpapers}"
# <==============================================================>
#  Using imagemagick, convert, resize and compress
# <==============================================================>
echo "Converting, resizing and compressing wallpapers using Imagemagick..."
# <==============================================================>
find "$WALLDIR" -maxdepth 1 -type f \( -iname "*.png" -o -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.bmp" -o -iname "*.tif" -o -iname "*.tiff" \) | \
parallel -j $(nproc) '
	infile="{}"
    magick "$infile" -filter Lanczos -resize 1920x \
		-define png:compression-strategy=1 \
		-define png:compression-filter=5 \
        -define png:compression-level=9 \
        -strip PNG24:"${infile}.png.tmp"
    mv "${infile}.png.tmp" "${infile%.*}.png"
'
# <==============================================================>
#  Compress further (+~5%) using zopflipng
# <==============================================================>
echo "Compressing wallpapers further using Zopflipng..."
# <==============================================================>
find "$WALLDIR" -maxdepth 1 -type f -name "*.png" | \
parallel -j $(nproc) 'zopflipng -y -m --filters=b "{}" "{}"'
# <==============================================================>
