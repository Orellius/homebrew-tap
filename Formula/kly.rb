class Kly < Formula
  desc "Agent-first macOS Apple Silicon Rust CLI toolbox and 3-tool MCP server"
  homepage "https://github.com/Orellius/kly"
  url "https://github.com/Orellius/kly/releases/download/v0.3.3/kly-v0.3.3-darwin-arm64.tar.gz"
  sha256 "48d1cb912339bee8bc2da8f80a273d0c8469728ea71769222fe1bbc7c14ea9c1"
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
