cask "santree" do
  version "0.1.19"
  sha256 "cba308036404bd4789e597eee52954bfcbf950e92cc30207e1ca01460f70ceaa"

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
