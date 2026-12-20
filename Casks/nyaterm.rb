cask "nyaterm" do
  arch arm: "arm64", intel: "x64"

  version "2.1.6"
  sha256 arm:   "649e3d52cc53ccb150e03e68e9ac409f81371ee854b77c36756105cb8da0c527",
         intel: "1dd404b76c0d1eec8781cf7e1d17cee75077a3ea2cc981ecb0cf5bd5dad5ee5e"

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

