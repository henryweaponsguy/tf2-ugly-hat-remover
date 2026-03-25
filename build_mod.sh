#!/bin/bash

python3 -m venv venv

./venv/bin/pip install --no-cache-dir vpk

curl -o nhcustom2_linux.zip https://pevhs.ch/tf2/nhcustom2/nhcustom2_linux.zip
curl -o database.csv https://pevhs.ch/tf2/nhcustom2/database.csv
curl -o no_hats_bgum.vpk https://pevhs.ch/tf2/vpk/nhbgum/no_hats_bgum.vpk

unzip nhcustom2_linux.zip
mv nhcustom2_linux/nhcustom2 nhcustom2

./venv/bin/vpk -x input no_hats_bgum.vpk

./nhcustom2

./venv/bin/vpk -c output ugly-hat-remover.vpk

rm -rf input/ nhcustom2_linux/ output/ venv/
