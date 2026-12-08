cask "santree" do
  version "0.1.18"
  sha256 "16e27d0af6bfd5864e9dd35b98a6f0804348827947af37c3ed1f646efdc6ee2d"

  url "https://github.com/santree-ai/santree/releases/download/v#{version}/santree-macos.dmg",
      verified: "github.com/santree-ai/santree/"
  name "santree"
  desc "Runs Codex and Claude Code across a repo's tickets, each in its own worktree"
  homepage "https://santree.toscanini.me/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # santree updates itself (stable channel; beta from its settings).
  auto_updates true

  app "santree.app"

  zap trash: [
    "~/Library/Application Support/com.santree.desktop",
    "~/Library/Caches/com.santree.desktop",
    "~/Library/WebKit/com.santree.desktop",
  ]
end
