class Tabwire < Formula
  desc "Cross-browser Rust MCP server and CLI for AI agents with Zero-Infobar Fast Path"
  homepage "https://github.com/Orellius/tabwire"
  version "0.6.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Orellius/tabwire/releases/download/v0.6.2/tabwire-v0.6.2-darwin-arm64.tar.gz"
      sha256 "62d0a876e048d08ba07b64d3d2b102388db71d7f708a1171e4ce0c758d3f178f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Orellius/tabwire/releases/download/v0.6.2/tabwire-v0.6.2-linux-x86_64.tar.gz"
      sha256 "1835e00faf2665cd4e12946f35d7fa15c2f58fa76a08862105e841dfd8ee4e8c"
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