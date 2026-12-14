cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.146"
  sha256 arm:   "8701169f69002fa0c09e9cd08736071942f346e448dedbc25e1897503a831208",
         intel: "7b3dd035a2a1b1a83c79ee5ac72431d2e6e5152aa9af5a27cae634fc10740602"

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
