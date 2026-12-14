class Tabwire < Formula
  desc "Cross-browser Rust MCP server and CLI for AI agents with Zero-Infobar Fast Path"
  homepage "https://github.com/Orellius/tabwire"
  version "0.6.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Orellius/tabwire/releases/download/v0.6.1/tabwire-v0.6.1-darwin-arm64.tar.gz"
      sha256 "a7cbfd8db193eac7a41497f6b1b8fc8b242242bde1532dda171377a08adebfbd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Orellius/tabwire/releases/download/v0.6.1/tabwire-v0.6.1-linux-x86_64.tar.gz"
      sha256 "2eb695bcb1fb5168cb67fd0233fabe38bd8de911355d6a18048d7be71e295d97"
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