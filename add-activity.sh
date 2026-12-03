#!/usr/bin/env bash
# Unpack a .h5p file into h5p/<name> so it can be played at play.html?a=<name>
# Usage: ./add-activity.sh path/to/my-quiz.h5p my-quiz
set -euo pipefail

if [ $# -ne 2 ]; then
  echo "Usage: $0 <file.h5p> <name>   (name: letters, numbers, dashes)" >&2
  exit 1
fi

file="$1"
name="$2"

if [[ ! "$name" =~ ^[A-Za-z0-9-]+$ ]]; then
  echo "Name must use only letters, numbers and dashes." >&2
  exit 1
fi

dest="h5p/$name"
rm -rf "$dest"
mkdir -p "$dest"
unzip -q "$file" -d "$dest"   # a .h5p file is just a zip

if [ ! -f "$dest/h5p.json" ]; then
  echo "No h5p.json found. Is $file a real .h5p file?" >&2
  exit 1
fi

echo "Added $dest"
echo "Link: https://<your-username>.github.io/HP5Example/play.html?a=$name"
