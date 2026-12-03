cask "container-app" do
  version "1.5.1"
  sha256 "30733285bd15b5b0ed3a851d94ef97d72920b32b6c397cef748698d670a60d9b"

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
    "~/Library/Preferences/com.opensoutheners.ContainerApp.plist",
  ]
end
