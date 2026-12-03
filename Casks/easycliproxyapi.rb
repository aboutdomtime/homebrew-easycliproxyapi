cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.129"
  sha256 arm:   "6899665fb0760256f3b8919618cdf882ee68f11d188017b31b01ddaf07613ffa",
         intel: "ed8973c0d3f98dd3c8f821b1bf77d37bc254e4523469ccf77fa50d8b105e9ed7"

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
