cask "token-slayer" do
  arch arm: "arm64", intel: "x64"

  version "0.30.25"
  sha256 arm:   "65d29da82dd40da3b483181b897d31eb7e5a70c3be3125e8d8ab329312dcdcb5",
         intel: "29d05c27c0eeec887b63d1f962a4cc4ae8684bd95e1206a318cf876cd8f93f5a"

  url "https://github.com/sigcrew/token-slayer-releases/releases/download/v#{version}/TokenSlayer-#{version}-mac-#{arch}.dmg",
      verified: "github.com/sigcrew/token-slayer-releases/"
  name "Token Slayer"
  desc "Shows Claude, Codex, Cursor and Antigravity usage limits as a pixel hero's HP"
  homepage "https://token-slayer.vercel.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Token Slayer.app"

  zap trash: [
    "~/Library/Application Support/Token Slayer",
    "~/Library/Preferences/com.tokenslayer.app.plist",
    "~/Library/Saved Application State/com.tokenslayer.app.savedState",
  ]
end
