#!/usr/bin/env bash
set -euo pipefail
rm -rf dist
mkdir -p dist
python3 -m zipfile -e games-package-shkola-v20-gotovi.zip dist
test -s dist/index.html
test -s dist/games.json
test -s dist/sitemap.xml
test -s dist/robots.txt
for game in intuitsiya fotografska-pamet otvad-poznatoto otvad-pogleda skritite-poslaniya patyat-na-svetlinata otvad-avtomatichniya-um; do
  test -s "dist/$game/index.html"
done
printf %s 'google-site-verification: google20ab31b1332b1b7d.html' > dist/google20ab31b1332b1b7d.html
