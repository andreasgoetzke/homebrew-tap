cask "appdater" do
  version "0.60.19"
  sha256 "c0a32cf89d5fbdc376b1ed124e4820784da764b9e62da5c574c29927f9006196"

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
