# alberti42/tap

Homebrew casks for macOS apps by Andrea Alberti.

| Cask | App |
|---|---|
| `syncglass` | [SyncGlass](https://github.com/alberti42/SyncGlass): shows which files iCloud Drive is uploading and downloading |
| `magic-warnings` | [Magic Warnings](https://github.com/alberti42/Magic-Warnings): notifies when the battery of a Magic Mouse, Trackpad or Keyboard drops below 20 % |
| `spacejumper` | [SpaceJumper](https://github.com/alberti42/SpaceJumper): sets how long the Space-switching, menu-bar and Dock animations take, and launches apps with keyboard shortcuts |

```sh
brew install --cask alberti42/tap/syncglass
brew install --cask alberti42/tap/spacejumper
brew install --cask alberti42/tap/magic-warnings
```

SyncGlass and SpaceJumper update themselves with Sparkle, so `brew upgrade`
skips them unless you pass `--greedy`. Magic Warnings has no updater:
`brew upgrade` updates it. `brew uninstall --zap <cask>` also removes the app's
settings and data.

Each app's `update-homebrew-tap.yml` workflow updates its cask when a release
is published.
