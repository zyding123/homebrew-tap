cask "shouye" do
  version "1.5.2"
  sha256 "7499a8c25ef44f88c467412a67505145254347350468e66a63b4bca3c8d7d3fc"

  url "https://github.com/zyding123/shouye/releases/download/v#{version}/Shouye-#{version}-macOS-universal.zip"
  name "守夜"
  desc "Menu-bar app that keeps your MacBook awake with the lid closed"
  homepage "https://github.com/zyding123/shouye"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "守夜.app"

  zap trash: [
    "~/.lidguard",
    "~/Library/Preferences/com.aries.lidguard.plist",
  ]
end
