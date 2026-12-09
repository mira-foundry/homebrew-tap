# Homebrew cask for Mira Terminal. It lives in the tap repository mira-foundry/homebrew-tap (Casks/mira-terminal.rb),
# so that `brew install --cask mira-foundry/tap/mira-terminal` works. Its version and both sha256 follow the latest release
# on their own (.github/workflows/update-cask.yml, every hour).
cask "mira-terminal" do
  arch arm: "arm64", intel: "x64"

  version "0.1.23"
  sha256 arm:   "8b67985a593ab4afb90a541e0ad685711fd5b159f4be079c34e33e78c9159e08",
         intel: "1e7cc6c06bd2ee6867b5f271a3ad782a1be0d6f907b0dfadc08b185f3ec6f084"

  url "https://github.com/mira-foundry/mira-terminal/releases/download/v#{version}/Mira-Terminal-macos-#{arch}.dmg"
  name "Mira Terminal"
  desc "Terminal for all your projects, agents and tasks"
  homepage "https://github.com/mira-foundry/mira-terminal"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Mira Terminal.app"

  zap trash: [
    "~/Library/Application Support/Mira Terminal",
    "~/Library/Preferences/dev.mira.terminal.plist",
    "~/Library/Saved Application State/dev.mira.terminal.savedState",
  ]
end
