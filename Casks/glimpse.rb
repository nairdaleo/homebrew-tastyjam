cask "glimpse" do
  version "1.1.0"
  sha256 "0106817f7c21afcc01fdc142d7c96b326901c52a0e53c2f3a4d14da1e1553deb"

  url "https://github.com/nairdaleo/Glimpse/releases/download/v#{version}/Glimpse-#{version}.dmg"
  name "Glimpse"
  desc "Compact menu bar system monitor"
  homepage "https://tastyjam.ca/glimpse/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Glimpse.app"

  uninstall quit: "com.tastyjam.glimpse"

  zap trash: [
    "~/Library/Caches/com.tastyjam.glimpse",
    "~/Library/HTTPStorages/com.tastyjam.glimpse",
    "~/Library/Preferences/com.tastyjam.glimpse.plist",
  ]
end
