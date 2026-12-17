cask "allowanywhere" do
  version "0.1.2"
  sha256 "d5c4c3d04198646d82f131ecfecab330f0aac2ec8826878a7908d4d37c052503"

  url "https://github.com/zyding123/allow-anywhere/releases/download/v#{version}/AllowAnywhere-#{version}-macOS-universal-adhoc.zip",
      verified: "github.com/zyding123/allow-anywhere/"
  name "AllowAnywhere"
  desc "One-click utility to toggle macOS Allow applications from Anywhere"
  homepage "https://github.com/zyding123/allow-anywhere"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "AllowAnywhere.app"

  zap trash: [
    "~/Library/Preferences/io.github.zyding123.allowanywhere.plist",
    "~/Library/Caches/io.github.zyding123.allowanywhere",
  ]
end
