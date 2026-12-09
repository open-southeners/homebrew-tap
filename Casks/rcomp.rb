cask "rcomp" do
  os macos: "macos-universal.dmg", linux: "linux-x86_64.AppImage"

  version "0.5.0"

  on_macos do
    sha256 "370dc6eafce414856a8c31f2986dbe75ce9451a1b1ae1cc588e719496008781f"
  end
  on_macos do
    app "Rcomp.app"

    zap trash: [
      "~/Library/Application Support/com.opensoutheners.rcomp",
      "~/Library/Caches/com.opensoutheners.rcomp",
      "~/Library/Preferences/com.opensoutheners.rcomp.plist",
    ]
  end
  on_linux do
    sha256 x86_64_linux: "2f330246f11f35b8bb5748f0d827876c646697ca71358a0cec32f6e6329e5259"
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "rcomp-desktop_#{version}_linux-x86_64.AppImage", target: "Rcomp.AppImage"
  end

  url "https://github.com/open-southeners/rcomp/releases/download/v#{version}/rcomp-desktop_#{version}_#{os}"
  name "RComp Desktop"
  desc "Desktop app for compressing and extracting archives"
  homepage "https://github.com/open-southeners/rcomp"

  livecheck do
    url :homepage
    strategy :github_latest
  end
end
