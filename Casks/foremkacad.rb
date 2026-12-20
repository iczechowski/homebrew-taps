cask "foremkacad" do
  version "0.4.44"
  sha256 "48c66e413cafb8dc6a6115b058dff6ce987240e76708d562aa2d713a6f72b949"

  url "https://foremkacad.pl/desktop/Foremka-#{version}-mac-arm64.zip"
  name "ForemkaCAD"
  desc "Desktop CAD application"
  homepage "https://foremkacad.pl/"

  livecheck do
    url "https://foremkacad.pl/desktop/latest-mac.yml"
    strategy :electron_builder
  end

  depends_on arch: :arm64

  app "Foremka.app"

  zap trash: [
    "~/Library/Application Support/Foremka",
    "~/Library/Preferences/pl.foremkacad.desktop.plist",
    "~/Library/Saved Application State/pl.foremkacad.desktop.savedState",
  ]
end
