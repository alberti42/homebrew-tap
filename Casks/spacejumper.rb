cask "spacejumper" do
  version "0.8.0"
  sha256 "6579dbc633e522340363886f89812d97981ea03c98e603fbb51a9b3196f4f4ab"

  url "https://github.com/alberti42/SpaceJumper/releases/download/v#{version}/SpaceJumper.zip"
  name "SpaceJumper"
  desc "Menu bar app to shorten Space switching animations and launch apps by shortcut"
  homepage "https://github.com/alberti42/SpaceJumper"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "SpaceJumper.app"

  uninstall quit: "io.alberti42.SpaceJumper"

  zap trash: [
    "~/Library/Application Support/io.alberti42.SpaceJumper",
    "~/Library/Caches/io.alberti42.SpaceJumper",
    "~/Library/HTTPStorages/io.alberti42.SpaceJumper",
    "~/Library/Preferences/io.alberti42.SpaceJumper.plist",
  ]
end
