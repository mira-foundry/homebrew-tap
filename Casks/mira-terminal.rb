# Homebrew cask for Mira Terminal. It lives in the tap repository mira-foundry/homebrew-tap (Casks/mira-terminal.rb),
# so that `brew install --cask mira-foundry/tap/mira-terminal` works. Its version and both sha256 follow the latest release
# on their own (.github/workflows/update-cask.yml, every hour).
cask "mira-terminal" do
  arch arm: "arm64", intel: "x64"

  version "0.1.16"
  sha256 arm:   "d933f9291333dc87b5b89eb14334e929e32c7dcd1b3f8a12371dc31561ed68cd",
         intel: "12f9a96f71779fea4d59f24651a5943d6eecda08435da67f332e42396a965bb7"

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
