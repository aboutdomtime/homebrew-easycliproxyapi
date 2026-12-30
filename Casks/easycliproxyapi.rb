cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.164"
  sha256 arm:   "97a2900e3f2663dc1420e97094c48f614222e8a68331ccd67cfe8ec2bd511cae",
         intel: "e2bf2ed3e17e74c2959d829ea4aab30db3165fc5a2521a96daca9f18d2b4ebef"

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
