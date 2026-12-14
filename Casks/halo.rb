# Homebrew cask template; scripts/release.sh fills in the version and checksum and writes
# it to the tap (niklascarlsen/homebrew-tap).
cask "halo" do
  version "0.1.0"
  sha256 "8403aff25932432b3b0b8d516ac5dc64584d32c09b22a43c6d286dbd865bd1a2"

  url "https://github.com/niklascarlsen/halo/releases/download/v#{version}/Halo-#{version}.zip"
  name "Halo"
  desc "Flexible window focus"
  homepage "https://github.com/niklascarlsen/halo"

  auto_updates true
  depends_on macos: :golden_gate

  app "Halo.app"

  uninstall quit: "com.niklascarlsen.halo"

  zap trash: [
    "~/Library/Caches/com.niklascarlsen.halo",
    "~/Library/HTTPStorages/com.niklascarlsen.halo",
    "~/Library/HTTPStorages/com.niklascarlsen.halo.binarycookies",
    "~/Library/Preferences/com.niklascarlsen.halo.plist",
  ]
end
