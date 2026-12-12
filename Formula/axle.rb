class Axle < Formula
  desc "Accessibility-first macOS GUI automation MCP server and Rust daemon"
  homepage "https://github.com/Orellius/axle"
  url "https://github.com/Orellius/axle/releases/download/v0.4.0/axle-v0.4.0-aarch64-apple-darwin.tar.gz"
  sha256 "406397f8360ee4711d8582a41c3935bf68b16be0664d657698c9f06dcf61de6d"
  license "AGPL-3.0-only"

  depends_on :macos
  depends_on arch: :arm64

  def install
    libexec.install "axle-agent", "axle-mcp", "axle"
    (libexec/"assets/icon").install "assets/icon/Axle.icns"
    libexec.install "plugin" if Dir.exist?("plugin")

    (bin/"axle-setup").write <<~SH
      #!/usr/bin/env bash
      set -euo pipefail
      IDENTITY="${AXLE_SIGN_IDENTITY:-Axle Local Signing}"
      KEYCHAIN="$HOME/Library/Keychains/login.keychain-db"
      APP="${AXLE_APP:-$HOME/Applications/Axle.app}"
      BUNDLE_ID="com.orellius.axle.agent"
      BIN="$HOME/Library/Application Support/axle/bin"
      SRC="#{libexec}"
      VERSION="#{version}"

      if ! security find-identity -v -p codesigning "$KEYCHAIN" 2>/dev/null | grep -Fq "\\"$IDENTITY\\""; then
        echo "info creating local code-signing certificate '$IDENTITY' in login keychain..."
        certdir="$(mktemp -d "${TMPDIR:-/tmp}/axle-cert.XXXXXX")"
        trap 'rm -rf "$certdir"' EXIT
        cat >"$certdir/cert.cfg" <<EOF
      [ req ]
      default_bits       = 2048
      distinguished_name = dn
      x509_extensions    = codesign
      prompt             = no

      [ dn ]
      CN = $IDENTITY

      [ codesign ]
      keyUsage         = critical, digitalSignature
      extendedKeyUsage = critical, codeSigning
      basicConstraints = critical, CA:false
      EOF
        openssl req -x509 -newkey rsa:2048 -nodes \\
          -keyout "$certdir/key.pem" -out "$certdir/cert.pem" \\
          -days 3650 -config "$certdir/cert.cfg" >/dev/null 2>&1
        openssl pkcs12 -export -legacy \\
          -inkey "$certdir/key.pem" -in "$certdir/cert.pem" \\
          -out "$certdir/id.p12" -passout pass:axle >/dev/null 2>&1
        security import "$certdir/id.p12" -k "$KEYCHAIN" -P axle -T /usr/bin/codesign >/dev/null
        security add-trusted-cert -d -r trustRoot -p codeSign -k "$KEYCHAIN" "$certdir/cert.pem" >/dev/null
        echo "ok   created and trusted '$IDENTITY'"
      fi

      mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
      rm -f "$APP/Contents/MacOS/axle-agent" "$APP/Contents/Resources/Axle.icns"
      cp "$SRC/axle-agent" "$APP/Contents/MacOS/axle-agent"
      cp "$SRC/assets/icon/Axle.icns" "$APP/Contents/Resources/Axle.icns"
      chmod 755 "$APP/Contents/MacOS/axle-agent"
      cat >"$APP/Contents/Info.plist" <<PLIST
      <?xml version="1.0" encoding="UTF-8"?>
      <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
      <plist version="1.0"><dict>
        <key>CFBundleExecutable</key><string>axle-agent</string>
        <key>CFBundleIdentifier</key><string>$BUNDLE_ID</string>
        <key>CFBundleName</key><string>Axle</string>
        <key>CFBundleDisplayName</key><string>Axle</string>
        <key>CFBundleIconFile</key><string>Axle</string>
        <key>CFBundlePackageType</key><string>APPL</string>
        <key>CFBundleShortVersionString</key><string>$VERSION</string>
        <key>CFBundleVersion</key><string>$VERSION</string>
        <key>LSUIElement</key><true/>
        <key>LSMinimumSystemVersion</key><string>14.0</string>
      </dict></plist>
      PLIST

      codesign --force -s "$IDENTITY" "$APP" 2>/dev/null
      codesign --verify --strict "$APP"

      mkdir -p "$BIN"
      for b in axle-mcp axle; do
        rm -f "${BIN:?}/${b:?}"
        cp "$SRC/$b" "$BIN/$b"
        chmod 755 "$BIN/$b"
      done
      codesign --force -i "com.orellius.axle.mcp" -s "$IDENTITY" "$BIN/axle-mcp" 2>/dev/null
      codesign --force -i "com.orellius.axle.cli" -s "$IDENTITY" "$BIN/axle" 2>/dev/null

      if [[ -d "$HOME/.gemini/config/plugins" && -d "$SRC/plugin" ]]; then
        rm -rf "$HOME/.gemini/config/plugins/axle"
        cp -R "$SRC/plugin" "$HOME/.gemini/config/plugins/axle"
      fi

      "$BIN/axle" install
      if launchctl print "gui/$(id -u)/$BUNDLE_ID" >/dev/null 2>&1; then
        launchctl kickstart -k "gui/$(id -u)/$BUNDLE_ID"
      fi
      "$BIN/axle" doctor || true
    SH
    chmod 0755, bin/"axle-setup"
  end

  def caveats
    <<~EOS
      To finish local code-signing (so macOS TCC grants survive upgrades) and install ~/Applications/Axle.app + LaunchAgent, run:
        axle-setup

      Then point any stdio MCP client at:
        ~/Library/Application Support/axle/bin/axle-mcp
    EOS
  end

  test do
    assert_path_exists bin/"axle-setup"
    assert_path_exists libexec/"axle-agent"
    assert_path_exists libexec/"axle-mcp"
    assert_path_exists libexec/"axle"
  end
end
