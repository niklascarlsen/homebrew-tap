# Homebrew cask template; scripts/release.sh fills in the version and checksum and writes
# it to the tap (niklascarlsen/homebrew-tap).
cask "leap" do
  version "0.2.1"
  sha256 "e55ec3016ad94026eb65146106cb891ecc1c6c0e81266b18746a359e77334bbf"

  url "https://github.com/niklascarlsen/leap/releases/download/v#{version}/Leap-#{version}.zip"
  name "Leap"
  desc "Keyboard-driven clicking and scrolling"
  homepage "https://github.com/niklascarlsen/leap"

  auto_updates true
  depends_on macos: :golden_gate

  app "Leap.app"

  uninstall quit: "com.niklascarlsen.leap"

  zap trash: [
    "~/Library/Preferences/com.niklascarlsen.leap.plist",
    "~/Library/Saved Application State/com.niklascarlsen.leap.savedState",
  ]
end
