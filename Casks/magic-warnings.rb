cask "magic-warnings" do
  version "1.1.1"
  sha256 "0ac98c557aa90fe6891e6e55068bf0e0cde20b8c041dfa218bc96e0bbb27bd8a"

  url "https://github.com/alberti42/Magic-Warnings/releases/download/v#{version}/Magic-Warnings-#{version}.zip"
  name "Magic Warnings"
  desc "Notifies when the battery of a Magic Mouse, Trackpad or Keyboard runs low"
  homepage "https://github.com/alberti42/Magic-Warnings"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Magic Warnings.app"

  uninstall launchctl: "io.alberti42.magic-warnings-launcher"

  zap trash: [
    "~/Library/Preferences/io.alberti42.magic-warnings.plist",
    "~/Library/Preferences/org.alberti42.magic-warnings.plist",
  ]

  caveats <<~EOS
    Open Magic Warnings once to install its background agent, which checks the
    battery levels every 10 minutes.
  EOS
end
