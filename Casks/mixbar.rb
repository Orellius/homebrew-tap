cask "mixbar" do
  version "1.2.5"
  sha256 "070d9575bbf0baec072b8a9a04b6511354f8fb825050bea958e385a3e7a198e7"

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
