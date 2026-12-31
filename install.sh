#!/bin/sh
# Builds blood-md and installs it for this user, with an entry in the applications menu.
set -eu
cd "$(dirname "$0")"

# Blood's own packages, with patches/ applied. Kept, and made again only when a patch changes.
version=v0.0.28
root="$PWD"
sum="$(cat patches/*.patch | sha256sum | cut -c1-12)"
source="${XDG_CACHE_HOME:-$HOME/.cache}/blood-md/$version-$sum"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
if [ ! -d "$source" ]; then
    git clone -q -c advice.detachedHead=false --depth 1 --branch "$version" https://github.com/anomalyco/blood.git "$work/blood"
    git -C "$work/blood" apply --index "$root"/patches/*.patch
    git -C "$work/blood" -c user.name=blood-md -c user.email=blood-md@localhost -c commit.gpgsign=false commit -qm "blood-md patches"
    git -C "$work/blood" -c tag.gpgsign=false tag -f "$version" >/dev/null
    mkdir -p "$(dirname "$source")"
    mv "$work/blood" "$source"
fi

# Built from a copy, so that package.lock keeps naming the released packages.
mkdir "$work/app"
cp ./*.blood package.lock "$work/app/"
(cd "$work/app" && BLOOD_PKG_OFFICIAL_REPO="$source" && export BLOOD_PKG_OFFICIAL_REPO &&
    blood pkg update >/dev/null && blood build --release -o "$root/blood-md")
strip blood-md
share="${XDG_DATA_HOME:-$HOME/.local/share}"
bin="$HOME/.local/bin"
install -Dm755 blood-md "$bin/blood-md"
install -Dm644 blood-md.svg "$share/icons/hicolor/scalable/apps/blood-md.svg"
mkdir -p "$share/applications"
# The desktop may not have ~/.local/bin in its path.
sed "s|^Exec=blood-md|Exec=$bin/blood-md|" blood-md.desktop > "$share/applications/blood-md.desktop"
update-desktop-database "$share/applications" 2>/dev/null || true
echo "Installed $bin/blood-md"
