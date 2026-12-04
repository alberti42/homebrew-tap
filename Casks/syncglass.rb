cask "syncglass" do
  version "0.4.1"
  sha256 "198758337eed47a55994152fc61b88b3fa4aef197c0c1232ea7a76cb7c7866dc"

  url "https://github.com/alberti42/SyncGlass/releases/download/v#{version}/SyncGlass.zip"
  name "SyncGlass"
  desc "Menu bar app showing which files iCloud Drive is uploading and downloading"
  homepage "https://github.com/alberti42/SyncGlass"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "SyncGlass.app"

  uninstall quit: "io.alberti42.SyncGlass"

  zap trash: [
    "~/Library/Application Support/io.alberti42.SyncGlass",
    "~/Library/Caches/io.alberti42.SyncGlass",
    "~/Library/HTTPStorages/io.alberti42.SyncGlass",
    "~/Library/Preferences/io.alberti42.SyncGlass.plist",
  ]
end
