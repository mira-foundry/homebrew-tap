# Homebrew cask for Mira Terminal. It lives in the tap repository mira-foundry/homebrew-tap (Casks/mira-terminal.rb),
# so that `brew install --cask mira-foundry/tap/mira-terminal` works. Its version and both sha256 follow the latest release
# on their own (.github/workflows/update-cask.yml, every hour).
cask "mira-terminal" do
  arch arm: "arm64", intel: "x64"

  version "0.1.7"
  sha256 arm:   "edd45c1f105b496b80e39a5a9bab7492aa9161c7f6c28f32557d1a91acd84317",
         intel: "97284c48b2df778db4b89c56fe7c337b3e8565af4918b514cb4ba465174af8a9"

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
