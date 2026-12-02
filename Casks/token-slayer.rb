cask "token-slayer" do
  arch arm: "arm64", intel: "x64"

  version "0.30.26"
  sha256 arm:   "aeccb9f50485bc17915bb04c1afda80a282ae962754c3dcfc9a6337899d41068",
         intel: "072196dc073cfe7baeac71fa0ae291c0d8d771333c610dbb42fe5b985ab11b62"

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
