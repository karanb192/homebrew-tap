cask "hindcast" do
  version "0.2.1"
  sha256 "5429f18492a51bdf2a22b8b0c37502da956005f278f142630738024532285de6"

  url "https://github.com/karanb192/hindcast/releases/download/v#{version}/Hindcast-#{version}-arm64-mac.zip"
  name "Hindcast"
  desc "Browse, search, and replay Claude Code, Codex, and Grok sessions"
  homepage "https://github.com/karanb192/hindcast"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Hindcast.app"

  zap trash: [
    "~/Library/Application Support/Hindcast",
    "~/Library/Application Support/hindcast",
    "~/Library/Preferences/in.karanbansal.hindcast.plist",
    "~/Library/Saved Application State/in.karanbansal.hindcast.savedState",
  ]
end
