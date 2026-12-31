#!/bin/sh
# Installs blood-md for this user, or elsewhere with PREFIX=/usr/local. Needs nothing but these files.
set -eu
cd "$(dirname "$0")"
prefix="${PREFIX:-$HOME/.local}"
install -Dm755 bin/blood-md "$prefix/bin/blood-md"
install -Dm644 lib/blood-md/libwgpu_native.so "$prefix/lib/blood-md/libwgpu_native.so"
install -Dm644 share/icons/hicolor/scalable/apps/blood-md.svg "$prefix/share/icons/hicolor/scalable/apps/blood-md.svg"
mkdir -p "$prefix/share/applications"
# The desktop may not have the folder in its path.
sed "s|^Exec=blood-md|Exec=$prefix/bin/blood-md|" share/applications/blood-md.desktop > "$prefix/share/applications/blood-md.desktop"
update-desktop-database "$prefix/share/applications" 2>/dev/null || true
echo "Installed $prefix/bin/blood-md"
missing="$(ldd "$prefix/bin/blood-md" | sed -n 's/^\s*\(.*\) => not found.*/\1/p')"
if [ -n "$missing" ]; then echo "It still needs these libraries from your system:"; echo "$missing"; fi
if ! command -v fc-match >/dev/null; then echo "Install fontconfig too: without its fc-match, italics and some scripts don't show."; fi
