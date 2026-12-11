cask "foremkacad" do
  version "0.4.35"
  sha256 "e2ea91724828f68985cea9fc187f41821a5f6e8e795ef53155152b48269dc81e"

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
