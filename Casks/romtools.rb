cask "romtools" do
  version "1.0.0"
  sha256 "868c0bceb0501e4e564e4cd67991a5e7172ead62b2ed1c272b37e57e25528935"

  url "https://github.com/open-southeners/RomTools/releases/download/v#{version}/RomTools.dmg"
  name "RomTools"
  desc "Inspect game ROMs and homebrew in Finder and Quick Look"
  homepage "https://github.com/open-southeners/RomTools"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "RomTools.app"

  uninstall quit: "com.d8vjork.RomTools"

  zap trash: [
    "~/Library/Caches/com.d8vjork.RomTools",
    "~/Library/Preferences/com.d8vjork.RomTools.plist",
    "~/Library/Saved Application State/com.d8vjork.RomTools.savedState",
  ]

  caveats <<~EOS
    Launch RomTools once after installation so macOS registers the
    embedded Quick Look extensions.
  EOS
end
