cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.137"
  sha256 arm:   "62372eddcd73e6f463c0f820c5887b41dd8fc4a7916fcd34742dd82cc9dc72df",
         intel: "7fe012b70838c244686ca82f4b92df61d6b14826e68699c861aa632a448b0de2"

  url "https://github.com/router-for-me/EasyCLIProxyAPI/releases/download/v#{version}/EasyCLIProxyAPI-v#{version}-Darwin-#{arch}.dmg"
  name "EasyCLIProxyAPI"
  desc "Desktop GUI for CLIProxyAPI and AI-agent configuration"
  homepage "https://github.com/router-for-me/EasyCLIProxyAPI"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "EasyCLIProxyAPI.app"
end
