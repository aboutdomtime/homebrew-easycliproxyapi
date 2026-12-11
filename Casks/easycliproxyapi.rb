cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.143"
  sha256 arm:   "925c28f5290902f8ff4ec466eb4a0c0bb7227d14f718abb271f10e95b0d73445",
         intel: "9dbb0770235149e9dfe7ba523173262fa466cf20ecd0e19dd96fc9da5a8cbe30"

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
