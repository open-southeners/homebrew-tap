cask "volume-cleaner" do
  version "0.2.0"
  sha256 "2df04382189728a4c6d21008ff6f3da7df0c0f8b88a0b377a79b2c6fdf88a018"

  url "https://github.com/open-southeners/VolumeCleaner/releases/download/#{version}/VolumeCleaner-#{version}.zip"
  name "VolumeCleaner"
  desc "See what fills your disks and clean the caches developer tools leave behind"
  homepage "https://github.com/open-southeners/VolumeCleaner"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "VolumeCleaner.app"

  zap trash: [
    "~/Library/Application Support/com.opensoutheners.VolumeCleaner",
    "~/Library/Caches/com.opensoutheners.VolumeCleaner",
    "~/Library/HTTPStorages/com.opensoutheners.VolumeCleaner",
    "~/Library/Preferences/com.opensoutheners.VolumeCleaner.plist",
  ]
end
