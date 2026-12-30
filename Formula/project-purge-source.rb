class ProjectPurgeSource < Formula
  desc "Move developer clutter to the Trash, built from source"
  homepage "https://davin-x.github.io/project-purge/"
  url "https://github.com/Davin-X/project-purge/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "11e1c88b4e14b36268812c7e2ddb2b85fbdb49212e85f692fa6487080fffb0bc"
  license "MIT"

  # Swift 6 needs Xcode or Command Line Tools 16, which need macOS 14.
  depends_on macos: :sonoma
  uses_from_macos "swift" => :build

  def install
    # SwiftPM's own sandbox cannot start inside Homebrew's.
    inreplace "scripts/build-app.sh", "set -- -c release", "set -- -c release --disable-sandbox"
    ENV["VERSION"] = version.to_s
    system "./scripts/build-app.sh"
    prefix.install ".build/app/Project Purge.app"
    bin.install_symlink prefix/"Project Purge.app/Contents/MacOS/project-purge"
  end

  def caveats
    <<~EOS
      To show the app in Applications:
        ln -s "#{opt_prefix}/Project Purge.app" /Applications/

      If you installed the cask, remove it first:
        brew uninstall --cask davin-x/tap/project-purge

      Update with brew upgrade, not the download offered inside the app.
    EOS
  end

  test do
    app = prefix/"Project Purge.app"
    system "codesign", "--verify", "--deep", "--strict", app
    plist = app/"Contents/Info.plist"
    assert_match version.to_s, shell_output("plutil -extract CFBundleShortVersionString raw '#{plist}'")
    assert_match "project-purge", shell_output("#{bin}/project-purge --help 2>&1", 64)
  end
end
