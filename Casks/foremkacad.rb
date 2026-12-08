cask "foremkacad" do
  version "0.4.27"
  sha256 "0d9cd50c38291220e7c6b781cc9148eaf4c4081e497af4c0c86db991b1e93bb5"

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
