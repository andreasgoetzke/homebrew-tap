cask "appdater" do
  version "0.60.15"
  sha256 "17253a8f1da2da37009555805ca733cf0acd17b693afd325363b45397c98891a"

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
