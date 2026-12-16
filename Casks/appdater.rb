cask "appdater" do
  version "0.57.4"
  sha256 "85402aa2712c04ddd32fa4b55f7cf98801e53a81634bfafdae8ce05d75bcaa6d"

  url "https://www.morpheus-apps.de/appdater/download/AppDater-#{version}-Universal.dmg"
  name "AppDater"
  desc "Finds and installs updates for installed apps"
  homepage "https://www.morpheus-apps.de/appdater/"

  livecheck do
    url "https://www.morpheus-apps.de/appdater/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "AppDater.app"

  zap trash: [
    "~/Library/Application Support/AppDater",
    "~/Library/Caches/de.appdater.app",
    "~/Library/Preferences/de.appdater.app.plist",
  ]
end
