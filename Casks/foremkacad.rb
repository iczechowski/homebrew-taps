cask "foremkacad" do
  version "0.4.22"
  sha256 "45dad654624034f55849b3160124cfab79d12299d45c33f318b462b3dbabdcc9"

  url "https://foremkacad.pl/desktop/Foremka-#{version}-mac-arm64.zip"
  name "Foremka CAD"
  desc "Desktop CAD application for mold design"
  homepage "https://foremkacad.pl/"

  depends_on arch: :arm64

  app "Foremka.app"

  zap trash: [
    "~/Library/Application Support/Foremka",
    "~/Library/Preferences/pl.foremkacad.desktop.plist",
    "~/Library/Saved Application State/pl.foremkacad.desktop.savedState",
  ]
end
