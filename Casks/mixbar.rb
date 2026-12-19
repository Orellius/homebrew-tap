cask "mixbar" do
  version "1.2.4"
  sha256 "5c5998acfb59587fafe512ba1327b605885f91e21b109d2f8ff12f8e40f2baf0"

  url "https://github.com/Orellius/mixbar/releases/download/v#{version}/MixBar-v#{version}.zip"
  name "MixBar"
  desc "Per-app macOS volume mixer and bass boost using CoreAudio Process Taps"
  homepage "https://github.com/Orellius/mixbar"

  depends_on macos: ">= :sequoia"

  app "MixBar.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/MixBar.app"]
  end

  caveats <<~EOS
    MixBar is ad-hoc signed. Grant System Audio Recording permission under:
      System Settings > Privacy & Security > Screen & System Audio Recording
  EOS
end
