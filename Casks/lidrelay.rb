cask "lidrelay" do
  version "0.1.0"
  sha256 "3b99ca8f10bcff4faf4e0586a168c4ab0f5569465ed797c4dc9cbd67fff04a12"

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
    LidRelay #{version} is a pre-release for testers. A handover by hand works
    with a Magic Keyboard and a Magic Mouse. The lid doing it on its own is not
    tested yet. What is tested and what is not:
      https://github.com/karanb192/lidrelay#status
  EOS
end
