cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.132"
  sha256 arm:   "54d3e0ec5e800a9dbbac02d77d6e33d0669fdae42451d25b4cb5fae68a3f8ed4",
         intel: "dab1ee76127fd030133f393529a7eaec7abb758e0b9d5593b62cb4dec444abc5"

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
