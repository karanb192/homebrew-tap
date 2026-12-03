cask "hindcast" do
  version "0.2.0"
  sha256 "700ac99282ed72d4f581b3f141422ddfecde48682d03b0d9eca2c9a3b7f6236a"

  url "https://github.com/karanb192/hindcast/releases/download/v#{version}/Hindcast-#{version}-arm64-mac.zip"
  name "Hindcast"
  desc "Browse, search, and replay Claude Code, Codex, and Grok sessions"
  homepage "https://github.com/karanb192/hindcast"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on formula: "ripgrep"
  depends_on :macos

  app "Hindcast.app"

  zap trash: [
    "~/Library/Application Support/Hindcast",
    "~/Library/Application Support/hindcast",
    "~/Library/Preferences/in.karanbansal.hindcast.plist",
    "~/Library/Saved Application State/in.karanbansal.hindcast.savedState",
  ]
end
