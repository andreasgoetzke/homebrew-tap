cask "appdater" do
  version "0.57.3"
  sha256 "8e193ce5c2cc671c9507e3869fd078e187628a33140da4bd3d85314411ce399c"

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
