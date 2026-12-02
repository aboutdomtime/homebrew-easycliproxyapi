cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.126"
  sha256 arm:   "4fbe5d959f4cf20c656d5ccbcbf3d38c6cce5496345d527f23b72a5eab84fbcc",
         intel: "039842431dbf376fc0a876c025e80b15cd74753b132fc94269342d3e69e8fb27"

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
