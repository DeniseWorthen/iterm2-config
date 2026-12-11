#!/bin/bash
# Copy the shared iTerm2 profiles into iTerm2's DynamicProfiles folder.
# iTerm2 notices the change and loads the profiles right away.
set -e
here="$(cd "$(dirname "$0")" && pwd)"
dest="$HOME/Library/Application Support/iTerm2/DynamicProfiles"
mkdir -p "$dest"
cp "$here/profiles/iterm2-profiles.json" "$dest/"
echo "Installed iterm2-profiles.json into: $dest"
