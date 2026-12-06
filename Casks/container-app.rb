cask "container-app" do
  version "1.7.0"
  sha256 "e760740a866b5e451ebb2f8563b1c0fd83f21d6b7320958810fa98ddd89467ba"

  url "https://github.com/open-southeners/ContainerApp/releases/download/#{version}/ContainerApp-#{version}.zip"
  name "Container"
  desc "Menu bar app and dashboard for Apple's container"
  homepage "https://github.com/open-southeners/ContainerApp"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on formula: "container"
  depends_on formula: "container-compose"
  depends_on macos: :tahoe

  app "Container.app"

  zap trash: [
    "~/Library/Application Support/com.opensoutheners.ContainerApp",
    "~/Library/Caches/com.opensoutheners.ContainerApp",
    "~/Library/Containers/com.opensoutheners.ContainerApp.Widgets",
    "~/Library/Group Containers/6ZKL3ZKFLP.com.opensoutheners.ContainerApp",
    "~/Library/Preferences/com.opensoutheners.ContainerApp.plist",
  ]
end
