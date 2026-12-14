cask "griply" do
  version "2.9.1"
  sha256 "944fc1bc32731593518191a3b7555a047a55a202d020bb83cf743a1c17acf5e8"

  url "https://storage.googleapis.com/griply-desktop-downloads/Griply-#{version}-universal.dmg"
  name "Griply"
  desc "Goal planner, habit tracker, and task manager"
  homepage "https://griply.app/"

  livecheck do
    url "https://storage.googleapis.com/griply-desktop-updates/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Griply.app"

  uninstall quit: "com.electron.griply"

  zap trash: [
    "~/Library/Application Support/Griply",
    "~/Library/Caches/com.electron.griply",
    "~/Library/Caches/griply-electron-updater",
    "~/Library/HTTPStorages/com.electron.griply",
    "~/Library/Logs/Griply",
    "~/Library/Preferences/com.electron.griply.plist",
    "~/Library/Saved Application State/com.electron.griply.savedState",
  ]
end
