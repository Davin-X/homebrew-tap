cask "project-purge" do
  version "0.5.0"
  sha256 "7c767512960af5c54e459881b95f4205019100a1010c00e63f4894266cbec7d0"

  url "https://github.com/Davin-X/project-purge/releases/download/v#{version}/ProjectPurge.dmg"
  name "Project Purge"
  desc "Move developer clutter to the Trash"
  homepage "https://davin-x.github.io/project-purge/"

  depends_on macos: :ventura

  app "Project Purge.app"
  binary "#{appdir}/Project Purge.app/Contents/MacOS/project-purge"

  zap trash: [
    "~/Library/Application Support/Project Purge",
    "~/Library/Preferences/io.github.davin-x.projectpurge.plist",
  ]

  caveats <<~EOS
    Project Purge is not notarized by Apple, so macOS blocks the first launch.
    Open it once, then choose System Settings > Privacy & Security > Open Anyway.

    If the app or the project-purge command is still blocked, run:
      xattr -dr com.apple.quarantine "#{appdir}/Project Purge.app"
  EOS
end
