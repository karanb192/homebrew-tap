cask "lidrelay" do
  version "0.1.1"
  sha256 "b4a6e5c2ee960f8666c731b20a760b2568c933527082eacd88f043427a328b22"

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
