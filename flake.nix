{
  description = "MeshCore Flutter Application";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      # Learn pinned versions directly from the repository's own declarations
      # so flake.nix stays in sync with pubspec.yaml, scripts/appimage-tools.json,
      # and android/app/build.gradle.kts without hardcoding them here.
      pubspecText = builtins.readFile ./pubspec.yaml;
      flutterMatch = builtins.match ".*\n  flutter:[ \t]+([0-9]+\\.[0-9]+\\.[0-9]+[^ \t\r\n#]*).*" pubspecText;
      pubspecFlutterVersion =
        if flutterMatch != null then
          builtins.elemAt flutterMatch 0
        else
          throw "Could not parse environment.flutter from pubspec.yaml";

      appimageTools = builtins.fromJSON (builtins.readFile ./scripts/appimage-tools.json);
      flutterPin = appimageTools.flutter;

      requiredFlutterVersion =
        if flutterPin.version == pubspecFlutterVersion then
          pubspecFlutterVersion
        else
          throw "Flutter pin mismatch: pubspec.yaml requires ${pubspecFlutterVersion}, but scripts/appimage-tools.json pins ${flutterPin.version}";

      androidGradleText = builtins.readFile ./android/app/build.gradle.kts;
      javaMatch = builtins.match ".*JavaVersion\\.VERSION_([0-9]+).*" androidGradleText;
      javaMajor =
        if javaMatch != null then
          builtins.elemAt javaMatch 0
        else
          throw "Could not parse JavaVersion.VERSION_* from android/app/build.gradle.kts";

      ndkMatch = builtins.match ".*ndkVersion[ \t]*=[ \t]*\"([0-9][^\"\r\n]*)\".*" androidGradleText;
      androidNdkVersion =
        if ndkMatch != null then
          builtins.elemAt ndkMatch 0
        else
          null;
    in
    flake-utils.lib.eachSystem supportedSystems (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        inherit (pkgs.stdenv.hostPlatform) isLinux isDarwin isx86_64;

        jdk = pkgs."jdk${javaMajor}";

        # Prefer an exact-version Flutter package from nixpkgs if available.
        nixpkgsFlutterCandidates = builtins.filter
          (pkg: builtins.isAttrs pkg && (pkg ? version) && pkg.version == requiredFlutterVersion)
          (builtins.attrValues (builtins.removeAttrs pkgs.flutterPackages [
            "mkFlutter"
            "wrapFlutter"
            "override"
            "overrideDerivation"
            "recurseForDerivations"
          ]));
        nixpkgsFlutter =
          if nixpkgsFlutterCandidates != [ ] then builtins.head nixpkgsFlutterCandidates else null;

        linuxBuildLibs = with pkgs; [
          gtk3
          glib
          gdk-pixbuf
          librsvg
          gobject-introspection
          sysprof
          libsysprof-capture
          libdatrie
          openssl
          libunwind
          vulkan-headers
          vulkan-loader
          libglvnd
          libGLU
          alsa-lib
          libsecret
          libgpg-error
          sqlite
          stdenv.cc.cc.lib
        ];

        linuxRuntimeLibs = with pkgs; [
          gtk3
          glib
          gdk-pixbuf
          cairo
          pango
          atk
          at-spi2-core
          harfbuzz
          freetype
          fontconfig
          libepoxy
          libx11
          sysprof
          libdatrie
          vulkan-loader
          libglvnd
          alsa-lib
          libsecret
          libgpg-error
          sqlite
          stdenv.cc.cc.lib
        ];

        # FHS runner so the repo-pinned upstream Flutter/Dart SDK (and prebuilt
        # native tools like flutter_tester, gen_snapshot, ONNX Runtime, Android
        # NDK/aapt2) execute cleanly on NixOS without requiring nix-ld.
        fhsRunScript = pkgs.writeShellScript "meshcore-flutter-fhs-run" ''
          if [ -n "''${MESHCORE_FHS_PATH+x}" ]; then
            export PATH="''${FLUTTER_ROOT:+$FLUTTER_ROOT/bin:}$MESHCORE_FHS_PATH:/usr/bin:/usr/sbin"
          fi
          if [ -n "''${MESHCORE_FHS_PKG_CONFIG_PATH+x}" ]; then
            export PKG_CONFIG_PATH="$MESHCORE_FHS_PKG_CONFIG_PATH"
          fi
          if [ -n "''${MESHCORE_FHS_NIX_CFLAGS_COMPILE+x}" ]; then
            export NIX_CFLAGS_COMPILE="$MESHCORE_FHS_NIX_CFLAGS_COMPILE"
          fi
          if [ -n "''${MESHCORE_FHS_NIX_CFLAGS_LINK+x}" ]; then
            export NIX_CFLAGS_LINK="$MESHCORE_FHS_NIX_CFLAGS_LINK"
          fi
          if [ -n "''${MESHCORE_FHS_NIX_LDFLAGS+x}" ]; then
            export NIX_LDFLAGS="$MESHCORE_FHS_NIX_LDFLAGS"
          fi
          exec "$@"
        '';

        fhsRunner = pkgs.buildFHSEnv {
          pname = "meshcore-flutter-fhs";
          version = requiredFlutterVersion;
          runScript = fhsRunScript;
          targetPkgs = p: with p; [
            stdenv.cc.cc.lib
            glibc
            zlib
            ncurses
            ncurses5
            libxml2
            openssl
            curl
            git
            which
            unzip
            xz
            gnutar
            bash
            coreutils
            gnugrep
            gnused
            findutils
            file
            patchelf
            binutils
            gtk3
            glib
            gdk-pixbuf
            cairo
            pango
            atk
            harfbuzz
            freetype
            fontconfig
            libepoxy
            at-spi2-atk
            at-spi2-core
            dbus
            libdatrie
            sysprof
            libsysprof-capture
            librsvg
            gobject-introspection
            libglvnd
            libGLU
            mesa
            mesa-demos
            vulkan-loader
            alsa-lib
            libsecret
            libunwind
            libgpg-error
            sqlite
            libx11
            libxcursor
            libxext
            libxfixes
            libxi
            libxinerama
            libxrandr
            libxrender
            libxcb
            wayland
            libxkbcommon
          ];
        };

        flutterTarball =
          if isLinux && isx86_64 then
            pkgs.fetchurl {
              url = flutterPin.url;
              sha256 = flutterPin.sha256;
            }
          else
            null;

        ensureFlutterSdkScript =
          if isLinux && isx86_64 then
            ''
              sdk_base="''${XDG_CACHE_HOME:-$HOME/.cache}/meshcore-open/flutter"
              sdk_dir="$sdk_base/${requiredFlutterVersion}"
              stamp_file="$sdk_dir/.meshcore-flutter-pin"
              expected_stamp="${requiredFlutterVersion}:${flutterPin.sha256}"

              if [ ! -f "$stamp_file" ] || [ "$(cat "$stamp_file" 2>/dev/null || true)" != "$expected_stamp" ]; then
                mkdir -p "$sdk_base"
                exec 9>"$sdk_base/.${requiredFlutterVersion}.lock"
                ${pkgs.util-linux}/bin/flock 9
                if [ ! -f "$stamp_file" ] || [ "$(cat "$stamp_file" 2>/dev/null || true)" != "$expected_stamp" ]; then
                  echo "Preparing Flutter ${requiredFlutterVersion} SDK in $sdk_dir ..." >&2
                  tmp_dir="$(mktemp -d "$sdk_base/.unpack.XXXXXX")"
                  trap 'rm -rf "$tmp_dir"' EXIT
                  ${pkgs.gnutar}/bin/tar --use-compress-program=${pkgs.xz}/bin/xz -xf ${flutterTarball} -C "$tmp_dir"
                  rm -rf "$sdk_dir"
                  mv "$tmp_dir/flutter" "$sdk_dir"
                  printf '%s\n' "$expected_stamp" > "$stamp_file"
                  rm -rf "$tmp_dir"
                  trap - EXIT
                fi
                exec 9>&-
              fi
            ''
          else
            ''
              sdk_base="''${XDG_CACHE_HOME:-$HOME/.cache}/meshcore-open/flutter"
              sdk_dir="$sdk_base/${requiredFlutterVersion}-${flutterPin.source_revision}"
              stamp_file="$sdk_dir/.meshcore-flutter-pin"
              expected_stamp="${requiredFlutterVersion}:${flutterPin.source_revision}"

              if [ ! -f "$stamp_file" ] || [ "$(cat "$stamp_file" 2>/dev/null || true)" != "$expected_stamp" ]; then
                mkdir -p "$sdk_base"
                exec 9>"$sdk_base/.${requiredFlutterVersion}.lock"
                ${pkgs.util-linux}/bin/flock 9
                if [ ! -f "$stamp_file" ] || [ "$(cat "$stamp_file" 2>/dev/null || true)" != "$expected_stamp" ]; then
                  echo "Bootstrapping Flutter ${requiredFlutterVersion} (${flutterPin.source_revision}) in $sdk_dir ..." >&2
                  tmp_dir="$(mktemp -d "$sdk_base/.clone.XXXXXX")"
                  trap 'rm -rf "$tmp_dir"' EXIT
                  ${pkgs.git}/bin/git init "$tmp_dir/flutter" >&2
                  ${pkgs.git}/bin/git -C "$tmp_dir/flutter" remote add origin https://github.com/flutter/flutter.git
                  ${pkgs.git}/bin/git -C "$tmp_dir/flutter" fetch --depth 1 origin "${flutterPin.source_revision}" >&2
                  ${pkgs.git}/bin/git -C "$tmp_dir/flutter" checkout --detach FETCH_HEAD >&2
                  rm -rf "$sdk_dir"
                  mv "$tmp_dir/flutter" "$sdk_dir"
                  printf '%s\n' "$expected_stamp" > "$stamp_file"
                  rm -rf "$tmp_dir"
                  trap - EXIT
                fi
                exec 9>&-
              fi
            '';

        mkWrappedTool = tool:
          pkgs.writeShellScriptBin tool ''
            set -euo pipefail
            ${ensureFlutterSdkScript}
            export FLUTTER_ROOT="$sdk_dir"
            export PUB_CACHE="''${PUB_CACHE:-$HOME/.pub-cache}"

            if [ "''${MESHCORE_IN_FLUTTER_FHS:-0}" = "1" ]; then
              exec "$sdk_dir/bin/${tool}" "$@"
            fi

            export MESHCORE_IN_FLUTTER_FHS=1
            export MESHCORE_FHS_PATH="$PATH"
            if [ -n "''${PKG_CONFIG_PATH+x}" ]; then
              export MESHCORE_FHS_PKG_CONFIG_PATH="$PKG_CONFIG_PATH"
            fi
            if [ -n "''${NIX_CFLAGS_COMPILE+x}" ]; then
              export MESHCORE_FHS_NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE"
            fi
            if [ -n "''${NIX_CFLAGS_LINK+x}" ]; then
              export MESHCORE_FHS_NIX_CFLAGS_LINK="$NIX_CFLAGS_LINK"
            fi
            if [ -n "''${NIX_LDFLAGS+x}" ]; then
              export MESHCORE_FHS_NIX_LDFLAGS="$NIX_LDFLAGS"
            fi
            exec ${fhsRunner}/bin/meshcore-flutter-fhs "$sdk_dir/bin/${tool}" "$@"
          '';

        flutterPackage =
          if nixpkgsFlutter != null then
            nixpkgsFlutter
          else if isLinux then
            pkgs.symlinkJoin {
              name = "flutter-${requiredFlutterVersion}-wrapped";
              paths = [
                (mkWrappedTool "flutter")
                (mkWrappedTool "dart")
              ];
            }
          else
            null;

        androidCmdlineUrl =
          if isDarwin then
            "https://dl.google.com/android/repository/commandlinetools-mac-13114758_latest.zip"
          else
            "https://dl.google.com/android/repository/commandlinetools-linux-13114758_latest.zip";

        androidSdkPackages =
          if androidNdkVersion != null then
            "'platform-tools' 'ndk;${androidNdkVersion}'"
          else
            "'platform-tools'";
      in
      {
        devShells.default = (pkgs.mkShell.override {
          stdenv = if isLinux then pkgs.clangStdenv else pkgs.stdenv;
        }) {
          nativeBuildInputs = with pkgs; [
            cmake
            ninja
            pkg-config
            jdk
            android-tools
            curl
            unzip
            git
          ]
          ++ pkgs.lib.optional (flutterPackage != null) flutterPackage
          ++ pkgs.lib.optionals isLinux [
            jq
            binutils
            util-linux
            patchelf
            file
            desktop-file-utils
            xdg-user-dirs
            shellcheck
            mesa-demos
            xz
            gnutar
            rsync
            which
          ];

          buildInputs = pkgs.lib.optionals isLinux linuxBuildLibs;

          shellHook = ''
            echo "MeshCore Flutter Development Environment"
            echo "Flutter pin: ${requiredFlutterVersion} (from pubspec.yaml & scripts/appimage-tools.json)"
            echo "JDK: ${jdk.version} (from android/app/build.gradle.kts)"
          '' + pkgs.lib.optionalString (flutterPackage == null) ''
            if ! command -v flutter >/dev/null; then
              echo "WARNING: flutter not on PATH; install Flutter ${requiredFlutterVersion}"
            else
              found_flutter="$(flutter --version 2>/dev/null | head -1)"
              case "$found_flutter" in
                "Flutter ${requiredFlutterVersion} "*) ;;
                *) echo "WARNING: this project requires Flutter ${requiredFlutterVersion}; found $found_flutter" ;;
              esac
            fi
          '' + pkgs.lib.optionalString (isLinux && nixpkgsFlutter == null) ''
            export FLUTTER_ROOT="''${XDG_CACHE_HOME:-$HOME/.cache}/meshcore-open/flutter/${if isx86_64 then requiredFlutterVersion else "${requiredFlutterVersion}-${flutterPin.source_revision}"}"
          '' + pkgs.lib.optionalString isLinux ''
            export LD_LIBRARY_PATH="${pkgs.lib.makeLibraryPath linuxRuntimeLibs}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
          '' + ''
            export JAVA_HOME="${jdk.home}"

            # Setup Android SDK in home directory (standard location).
            # Append after PATH so Nix-provided android-tools (adb/fastboot)
            # are not shadowed by unpatched upstream binaries on NixOS.
            export ANDROID_HOME="$HOME/Android/Sdk"
            export ANDROID_SDK_ROOT="$ANDROID_HOME"
            export PATH="$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/tools/bin"

            if [ ! -d "$ANDROID_HOME" ]; then
              echo "NOTE: Android SDK not found at $ANDROID_HOME (only needed for Android builds)."
              echo "To install it, run:"
              echo ""
              cat << 'EOF'
mkdir -p ~/Android/Sdk && cd ~/Android/Sdk && \
curl -fLo cmdline-tools.zip ${androidCmdlineUrl} && \
unzip -q cmdline-tools.zip -d cmdline-tools-tmp && \
mkdir -p cmdline-tools && \
rm -rf cmdline-tools/latest && \
mv cmdline-tools-tmp/cmdline-tools cmdline-tools/latest && \
rmdir cmdline-tools-tmp && \
rm cmdline-tools.zip && \
yes | ./cmdline-tools/latest/bin/sdkmanager --sdk_root=~/Android/Sdk ${androidSdkPackages}
EOF
              echo ""
            else
              echo "Android SDK: $ANDROID_HOME"
            fi
          '';
        };
      }
    );
}
