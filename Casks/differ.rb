cask "differ" do
  version "0.1.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/open-southeners/differ/releases/download/#{version}/Differ-#{version}.zip"
  name "Differ"
  desc "Diff viewer for text, images, PDFs, folders and git revisions"
  homepage "https://getdiffer.app"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Differ.app"
  binary "#{appdir}/Differ.app/Contents/Helpers/differ"

  zap trash: [
    "~/Library/Application Support/com.fournova.Tower3/CompareTools/differ.sh",
    "~/Library/Application Support/com.unikia.differ",
    "~/Library/Caches/com.unikia.differ",
    "~/Library/Containers/com.unikia.differ.CompareAction",
    "~/Library/Containers/com.unikia.differ.PatchPreview",
    "~/Library/HTTPStorages/com.unikia.differ",
    "~/Library/Preferences/com.unikia.differ.plist",
    "~/Library/Saved Application State/com.unikia.differ.savedState",
  ]
end
