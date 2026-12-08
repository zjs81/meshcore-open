#!/usr/bin/env bash
# Write a Nix flake, as a tarball, that installs one release's Linux AppImages.
#
#   scripts/release/nix_flake.sh <dist-dir> <version> <download-base-url>
#
# Reads meshcore-open-<version>-linux-{x86_64,aarch64}.AppImage from <dist-dir>
# and writes <dist-dir>/meshcore-open-nix-flake.tar.gz, pinned to those files'
# hashes. <download-base-url> is the release's download folder, for example
# https://github.com/OWNER/REPO/releases/download/TAG. Users then run
#
#   nix run "<download-base-url>/meshcore-open-nix-flake.tar.gz"
#
# Exits 0 without writing anything when no Linux AppImage is present.
set -euo pipefail

if [[ $# -ne 3 ]]; then
  echo "usage: $0 <dist-dir> <version> <download-base-url>" >&2
  exit 2
fi

dist=$1
version=$2
base=${3%/}

entries=""
for pair in x86_64-linux:x86_64 aarch64-linux:aarch64; do
  system=${pair%%:*}
  arch=${pair##*:}
  file="meshcore-open-${version}-linux-${arch}.AppImage"
  [[ -f "$dist/$file" ]] || continue
  hash="sha256-$(openssl dgst -sha256 -binary "$dist/$file" | base64 -w0)"
  # GitHub serves asset names with "+" as %2B.
  url="${base}/${file//+/%2B}"
  entries+="        ${system} = { url = \"${url}\"; hash = \"${hash}\"; };"$'\n'
done

if [[ -z $entries ]]; then
  echo "No Linux AppImages in $dist; skipping the Nix flake." >&2
  exit 0
fi

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir "$work/meshcore-open"

cat > "$work/meshcore-open/flake.nix" <<EOF
{
  description = "MeshCore Open ${version} (Linux AppImage)";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      version = "${version}";
      appImages = {
${entries}      };
      forSystems = f: nixpkgs.lib.genAttrs (builtins.attrNames appImages)
        (system: f nixpkgs.legacyPackages.\${system} appImages.\${system});
    in
    {
      packages = forSystems (pkgs: appImage:
        let
          pname = "meshcore-open";
          src = pkgs.fetchurl appImage;
          contents = pkgs.appimageTools.extractType2 { inherit pname version src; };
          meshcore-open = pkgs.appimageTools.wrapType2 {
            inherit pname version src;
            extraInstallCommands = ''
              install -Dm644 \${contents}/usr/share/applications/com.meshcore.meshcore_open.desktop \\
                \$out/share/applications/com.meshcore.meshcore_open.desktop
              substituteInPlace \$out/share/applications/com.meshcore.meshcore_open.desktop \\
                --replace-fail 'Exec=meshcore_open' 'Exec=\${pname}'
              if [ -d \${contents}/usr/share/icons ]; then
                mkdir -p \$out/share
                cp -r \${contents}/usr/share/icons \$out/share/
              fi
            '';
            meta = {
              description = "MeshCore Open, a client for MeshCore radios";
              homepage = "https://github.com/zjs81/meshcore-open";
              mainProgram = pname;
              platforms = builtins.attrNames appImages;
            };
          };
        in
        {
          inherit meshcore-open;
          default = meshcore-open;
        });
    };
}
EOF

tar -C "$work" -czf "$dist/meshcore-open-nix-flake.tar.gz" meshcore-open
echo "Wrote $dist/meshcore-open-nix-flake.tar.gz"
