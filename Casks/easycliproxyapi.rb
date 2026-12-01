cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.123"
  sha256 arm:   "5830ff6c5ef592121a2eeb05b7a8c4fa53ceffff22674bdd42e4dedcd47b288f",
         intel: "768088f57cd55458ab8adc579ad1462307796f0f8f7a4e00a44ee99f8e497da5"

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
