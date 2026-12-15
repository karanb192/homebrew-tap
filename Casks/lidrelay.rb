cask "lidrelay" do
  version "0.1.2"
  sha256 "5e78c04c49d503ff447fc7cb88248d0c1a138d616f160acae2e9dbbe60f737d4"

  url "https://github.com/karanb192/lidrelay/releases/download/v#{version}/LidRelay-#{version}-mac.zip"
  name "LidRelay"
  desc "Switch a Magic Keyboard, Mouse or Trackpad between two Macs over Bluetooth"
  homepage "https://github.com/karanb192/lidrelay"

  depends_on macos: :sonoma

  app "LidRelay.app"

  uninstall quit: "in.karanbansal.lidrelay"

  zap trash: [
    "~/Library/Logs/LidRelay.log",
    "~/Library/Preferences/in.karanbansal.lidrelay.plist",
  ]

  caveats <<~EOS
    LidRelay #{version} is a pre-release for testers. Its release notes say
    what has been tried on hardware and what has not:
      https://github.com/karanb192/lidrelay/releases/tag/v#{version}
  EOS
end
