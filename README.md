# Homebrew Tap: Morpheus Apps

Installationseinträge für Homebrew. Enthält keinen Quelltext – nur Verweise auf die signierten, von Apple notarisierten Downloads auf [morpheus-apps.de](https://www.morpheus-apps.de/).

Installation entries for Homebrew. Contains no source code – only references to the signed, Apple-notarized downloads on [morpheus-apps.de](https://www.morpheus-apps.de/).

## AppDater

```sh
brew tap andreasgoetzke/tap
brew trust --cask andreasgoetzke/tap/appdater
brew install --cask appdater
```

Homebrew lädt Einträge aus Taps außerhalb des offiziellen Katalogs erst nach `brew trust`. / Homebrew only loads entries from taps outside its official catalog after `brew trust`.

AppDater aktualisiert sich danach selbst; `brew upgrade` ist nicht nötig. / AppDater then updates itself; `brew upgrade` is not needed.
