cask "foremkacad" do
  version "0.4.31"
  sha256 "77775fefed4a19b2dd592ab134609076374ebecabcf3802eb22e6cd47a74d2b4"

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
