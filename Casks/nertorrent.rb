cask "nertorrent" do
  version "0.3.0"
  sha256 "5ec24ff2d34263891c80b36d8cfd111cd66200b48672abccf8e0f27cc2ed2508"

  url "https://github.com/attilanemeth/nerTorrent/releases/download/v#{version}/nertorrent_#{version}_universal.dmg"
  name "nerTorrent"
  desc "Fast, simple BitTorrent client"
  homepage "https://github.com/attilanemeth/nerTorrent"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  # The macOS app bundle is being renamed to nerTorrent.app.
  app "nerTorrent.app"

  zap trash: [
    "~/Library/Application Support/io.github.attilanemeth.nertorrent",
    "~/Library/Application Support/nertorrent",
    "~/Library/Caches/io.github.attilanemeth.nertorrent",
    "~/Library/Logs/io.github.attilanemeth.nertorrent",
    "~/Library/Preferences/io.github.attilanemeth.nertorrent.plist",
    "~/Library/Saved Application State/io.github.attilanemeth.nertorrent.savedState",
    "~/Library/WebKit/io.github.attilanemeth.nertorrent",
  ]

  caveats <<~EOS
    nerTorrent is not notarized. If macOS blocks the first launch, open
    System Settings > Privacy & Security and select Open Anyway, or run:

      xattr -dr com.apple.quarantine "#{appdir}/nerTorrent.app"

    Repeat this after a brew upgrade. Use the in-app updater for normal updates.
  EOS
end
