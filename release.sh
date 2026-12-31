#!/bin/sh
# Makes dist/blood-md-VERSION-linux-x86_64.tar.gz: the program for any 64-bit Intel or AMD
# processor, the graphics library it needs, and an installer.
set -eu
cd "$(dirname "$0")"
root="$PWD"
version="$(sed -n 's/^ *version: "\(.*\)"$/\1/p' package.blood)"
wgpu=v29.0.1.1
name="blood-md-$version-linux-x86_64"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

fetch() { curl -fsSL -o "$2" "https://$1"; }
fetch "github.com/gfx-rs/wgpu-native/releases/download/$wgpu/wgpu-linux-x86_64-release.zip" "$tmp/wgpu.zip"
unzip -q "$tmp/wgpu.zip" -d "$tmp/wgpu"
# Built against the one in /usr/local, so that has to be the one that is packed.
cmp "$tmp/wgpu/lib/libwgpu_native.so" /usr/local/lib/libwgpu_native.so
cmp "$tmp/wgpu/include/webgpu/webgpu.h" /usr/local/include/webgpu/webgpu.h

# A compiler that has the program look for the library next to itself, not in /usr/local.
cat > "$tmp/release-clang" <<EOF
#!/bin/bash
args=()
for a in "\$@"; do
    case "\$a" in
        -Wl,-rpath,/usr/local/lib) a='-Wl,-rpath,\$ORIGIN/../lib/blood-md' ;;
    esac
    args+=("\$a")
done
exec ${CC:-clang-23} "\${args[@]}"
EOF
chmod +x "$tmp/release-clang"
BLOOD_CC="$tmp/release-clang" BLOOD_CPU=generic ./build.sh

out="$tmp/$name"
install -Dm755 blood-md "$out/bin/blood-md"
install -Dm644 "$tmp/wgpu/lib/libwgpu_native.so" "$out/lib/blood-md/libwgpu_native.so"
strip --strip-unneeded "$out/lib/blood-md/libwgpu_native.so"
install -Dm644 blood-md.svg "$out/share/icons/hicolor/scalable/apps/blood-md.svg"
install -Dm644 blood-md.desktop "$out/share/applications/blood-md.desktop"
install -m755 packaging/install.sh "$out/install.sh"
cp LICENSE "$out/"
mkdir "$out/licenses"
blood="$(ls -d "${XDG_CACHE_HOME:-$HOME/.cache}"/blood-md/v*-"$(cat patches/*.patch | sha256sum | cut -c1-12)")"
cp "$blood/LICENSE" "$out/licenses/blood-LICENSE"
cp "$blood/THIRD-PARTY-NOTICES.md" "$out/licenses/blood-THIRD-PARTY-NOTICES.md"
cp "$blood/UNICODE-LICENSE.txt" "$out/licenses/"
fetch "raw.githubusercontent.com/gfx-rs/wgpu-native/$wgpu/LICENSE.MIT" "$out/licenses/wgpu-native-LICENSE.MIT"
fetch "raw.githubusercontent.com/gfx-rs/wgpu-native/$wgpu/LICENSE.APACHE" "$out/licenses/wgpu-native-LICENSE.APACHE"

mkdir -p dist
tar -C "$tmp" --owner=0 --group=0 --numeric-owner -czf "dist/$name.tar.gz" "$name"
(cd dist && sha256sum "$name.tar.gz" > "$name.tar.gz.sha256")
echo "Made $root/dist/$name.tar.gz"
