cask "nyaterm" do
  arch arm: "arm64", intel: "x64"

  version "2.1.4"
  sha256 arm:   "a52bcc1e6bbef6bd79870beafff8a72bab2f5993ee878e77c0fb1892ebd8a85d",
         intel: "9cd9089c398af8937488dabf83bec94ecbd2771b4d80aea20ea3c6deef6f3c24"

  url "https://github.com/nyakang/nyaterm/releases/download/v#{version}/NyaTerm_#{version}_macos_#{arch}.dmg"
  name "NyaTerm"
  desc "Modern remote terminal workspace"
  homepage "https://nyaterm.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "NyaTerm.app"

  zap trash: [
    "~/Library/Application Support/com.kang.nyaterm",
    "~/Library/Application Support/NyaTerm",
    "~/Library/Caches/com.kang.nyaterm",
    "~/Library/Logs/com.kang.nyaterm",
    "~/Library/Logs/NyaTerm",
    "~/Library/Preferences/com.kang.nyaterm.plist",
    "~/Library/Saved Application State/com.kang.nyaterm.savedState",
  ]
end

