cask "appdater" do
  version "0.48.3"
  sha256 "34b632c8be33c0f8591e9ee2d96d3272651c27d263ca3c6f360a75666e85bc6e"

  url "https://morpheus-apps.de/appdater/download/AppDater-#{version}-Universal.dmg"
  name "AppDater"
  desc "Finds and installs updates for your Mac apps"
  homepage "https://www.morpheus-apps.de/appdater/"

  livecheck do
    url "https://www.morpheus-apps.de/appdater/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :tahoe"

  app "AppDater.app"

  zap trash: [
    "~/Library/Application Support/AppDater",
    "~/Library/Caches/de.appdater.app",
    "~/Library/Preferences/de.appdater.app.plist",
  ]
end
