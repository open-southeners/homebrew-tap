cask "differ" do
  version "1.0.0"
  sha256 "eb0a3b4e876b09ccea7c641b49a64ae8b69aa80de6cccd8c01f5268b76488921"

  url "https://github.com/open-southeners/differ/releases/download/#{version}/Differ-#{version}.zip"
  name "Differ"
  desc "Diff viewer for text, images, PDFs, folders and git revisions"
  homepage "https://getdiffer.app/"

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
