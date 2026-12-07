# Homebrew cask template; scripts/release.sh fills in the version and checksum and writes
# it to the tap (niklascarlsen/homebrew-tap).
cask "leap" do
  version "0.2.0"
  sha256 "451b751112bb3bf7a237b7388f11e0965af55727db5c3dcaed8821867e1ab536"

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
