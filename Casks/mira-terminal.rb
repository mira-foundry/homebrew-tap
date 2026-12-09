# Homebrew cask for Mira Terminal. It lives in the tap repository mira-foundry/homebrew-tap (Casks/mira-terminal.rb),
# so that `brew install --cask mira-foundry/tap/mira-terminal` works. Its version and both sha256 follow the latest release
# on their own (.github/workflows/update-cask.yml, every hour).
cask "mira-terminal" do
  arch arm: "arm64", intel: "x64"

  version "0.1.28"
  sha256 arm:   "f09a640656741f330b2b34bfe3a284e1b32c0e0396f174805ebe343c72601579",
         intel: "2786d651b01c3ff8ac1917c56b37a4d5fda3e547afaf07ebdcd7643f2db1f4c5"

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
