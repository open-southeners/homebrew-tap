cask "volume-cleaner" do
  version "0.1.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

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
