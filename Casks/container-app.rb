cask "container-app" do
  version "1.11.0"
  sha256 "b7084315f2f072ef2a865febde4fdb5a782819a1fcfd7e8a33338ffda749da9f"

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
