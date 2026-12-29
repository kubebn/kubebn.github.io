#!/usr/bin/env bash
# Builds _site/: the CV page and its PDFs from cv.md, and the blog from blog/.
# Run it with `mise run build`. Chrome and poppler (pdfinfo) must be installed.
# The PDF with a photo is built when site/photo.jpg exists.
set -euo pipefail
cd "$(dirname "$0")"
: "${CHROME:?run this with: mise run build}"

rm -rf _site
mkdir _site
cp -R site/base.css site/cv.css site/favicon.svg site/fonts _site/

# "Updated" is when cv.md last changed, not when the site was last built.
if [ -n "$(git status --porcelain -- cv.md)" ]; then
  updated=$(date +'%B %Y')
else
  updated=$(git log -1 --format=%cd --date=format:'%B %Y' -- cv.md)
fi

page() { # output file, extra pandoc options
  local out=$1; shift
  pandoc cv.md --from markdown-auto_identifiers --to html5 --standalone --wrap none --template site/template.html \
    --lua-filter site/cv.lua --metadata pagetitle="Boriss Novickovs - CV" \
    --metadata updated="$updated" "$@" --output "_site/$out"
}

pdf() { # input html, output pdf
  "$CHROME" --headless --disable-gpu --no-pdf-header-footer \
    --print-to-pdf="_site/$2" "file://$PWD/_site/$1" 2>/dev/null
  local pages
  pages=$(pdfinfo "_site/$2" | awk '/^Pages:/{print $2}')
  [ "$pages" = 2 ] || { echo "$2 has $pages pages, expected 2" >&2; exit 1; }
  echo "built _site/$2"
}

if [ -f site/photo.jpg ]; then
  cp site/photo.jpg _site/
  page index.html --metadata photo-pdf=true
  page photo.html --metadata photo=true
  pdf photo.html boriss-novickovs-cv-photo.pdf
  rm _site/photo.html _site/photo.jpg
else
  echo "no site/photo.jpg: skipping the PDF with photo"
  page index.html
fi
pdf index.html boriss-novickovs-cv.pdf

hugo --source blog --destination "$PWD/_site/blog" --panicOnWarning --quiet
echo "built _site/blog"
