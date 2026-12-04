# Homebrew cask for Mira Terminal. It lives in the tap repository mira-foundry/homebrew-tap (Casks/mira-terminal.rb),
# so that `brew install --cask mira-foundry/tap/mira-terminal` works. Its version and both sha256 follow the latest release
# on their own (.github/workflows/update-cask.yml, every hour).
cask "mira-terminal" do
  arch arm: "arm64", intel: "x64"

  version "0.1.11"
  sha256 arm:   "2aac74661e856349223e2ef0e6276c689df4c77ae6214f4f8576b31b5e7614fa",
         intel: "0337c682d0dafab17982123d74fbb62972427515a790cecb9cee04744c6f2f81"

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
