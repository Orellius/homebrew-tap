class Tabwire < Formula
  desc "Cross-browser Rust MCP server and CLI for AI agents with Zero-Infobar Fast Path"
  homepage "https://github.com/Orellius/tabwire"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Orellius/tabwire/releases/download/v0.6.0/tabwire-v0.6.0-darwin-arm64.tar.gz"
      sha256 "c2d91bf1ce876c9263a0c607c828a43ca4df3f0ff84549a9bbb6f0d39b1f0a5a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Orellius/tabwire/releases/download/v0.6.0/tabwire-v0.6.0-linux-x86_64.tar.gz"
      sha256 "54108837f8820544b55fae355a5f782dfb1dcb4fb05c03d8d08417107e97141e"
    end
  end

  def install
    bin.install "tabwire"
    (share/"tabwire/ext/chromium").install Dir["ext/chromium/*"] if Dir.exist?("ext/chromium")
  end

  def caveats
    <<~EOS
      To register Browser Native Messaging hosts and AI agent MCP configs, run:
        tabwire setup

      Then install the browser extension:
        - Firefox / Zen / Floorp / LibreWolf:
          https://addons.mozilla.org/firefox/addon/tabwire/
        - Brave / Chrome / Edge / Vivaldi / Opera / Arc:
          Open chrome://extensions -> Developer mode -> Load unpacked:
          #{share}/tabwire/ext/chromium
    EOS
  end

  test do
    assert_match "tabwire", shell_output("#{bin}/tabwire --version")
    assert_path_exists share/"tabwire/ext/chromium/manifest.json"
  end
end