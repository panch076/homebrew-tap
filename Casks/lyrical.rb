cask "lyrical" do
  version "1.4.0"
  sha256 "ec457fbc15bb44accce8d321c4e2e469fbabf6748a7d5018b6cd9299916c7ba2"

  url "https://github.com/panch076/Lyrical/releases/download/v#{version}/Lyrical-#{version}.zip"
  name "Lyrical"
  desc "Synced lyrics for what's playing, in a floating window or full screen"
  homepage "https://github.com/panch076/Lyrical"

  # Only the Mac releases (v1.4.0); the Windows & Linux ones are tagged desktop-v*.
  livecheck do
    url :url
    strategy :github_releases
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :sonoma

  app "Lyrical.app"

  # The app isn't notarized, so without this macOS refuses to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Lyrical.app"]
  end

  zap trash: [
    "~/Library/Caches/app.lyrical.Lyrical",
    "~/Library/HTTPStorages/app.lyrical.Lyrical",
    "~/Library/Preferences/app.lyrical.Lyrical.plist",
    "~/Library/Saved Application State/app.lyrical.Lyrical.savedState",
  ]

  caveats <<~EOS
    On first launch, allow the prompts Lyrical shows: Automation for your music
    apps, Screen & System Audio Recording for Shazam and the visualizer, and
    Local Network if you use Stream to a browser. Updates may ask again.
  EOS
end
