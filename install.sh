#!/bin/sh
# Builds blood-md and installs it for this user, with an entry in the applications menu.
set -eu
cd "$(dirname "$0")"
./build.sh
share="${XDG_DATA_HOME:-$HOME/.local/share}"
bin="$HOME/.local/bin"
install -Dm755 blood-md "$bin/blood-md"
install -Dm644 blood-md.svg "$share/icons/hicolor/scalable/apps/blood-md.svg"
mkdir -p "$share/applications"
# The desktop may not have ~/.local/bin in its path.
sed "s|^Exec=blood-md|Exec=$bin/blood-md|" blood-md.desktop > "$share/applications/blood-md.desktop"
update-desktop-database "$share/applications" 2>/dev/null || true
echo "Installed $bin/blood-md"
