cask "foremkacad" do
  version "0.4.26"
  sha256 "a0ca34f8350c9a5e0e01ad74765122817eb76382e42f115f25bfa9cb5bb08c3e"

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
