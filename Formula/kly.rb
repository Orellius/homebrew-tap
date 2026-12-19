class Kly < Formula
  desc "Agent-first macOS Apple Silicon Rust CLI toolbox and 3-tool MCP server"
  homepage "https://github.com/Orellius/kly"
  url "https://github.com/Orellius/kly/releases/download/v0.3.2/kly-v0.3.2-darwin-arm64.tar.gz"
  sha256 "0299adf15b5855680b1b26cf747a995de63ce581601b917cb67cc739725ec1c9"
  license "AGPL-3.0-only"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "kly"
    (share/"kly/plugin").install Dir["plugin/*"] if Dir.exist?("plugin")
  end

  test do
    assert_match "kly", shell_output("#{bin}/kly --version")
  end
end
