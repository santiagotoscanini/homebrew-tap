cask "daedalus-agent" do
  version "0.37.1"
  sha256 "287873f1c6fc1c91cc46e83d7ed4d3cd116f27f4302b7c5f0d87fed5e80a4ff9"

  url "https://github.com/daedalus-sh/daedalus/releases/download/agent-v#{version}/daedalus-agent-macos.dmg",
      verified: "github.com/daedalus-sh/daedalus/"
  name "Daedalus Agent"
  desc "Joins a Mac to a Daedalus home server: presence, telemetry, Claude Code remote control"
  homepage "https://daedalus.toscanini.me/"

  livecheck do
    url :url
    regex(/^agent-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  # The agent updates itself, verified against the release key it carries.
  auto_updates true
  depends_on macos: ">= :ventura"

  app "Daedalus Agent.app"

  # The app's own uninstall: logs the Mac out and removes the service and the
  # menu bar app's jobs and root's copy of the app.
  uninstall script:    {
              executable:   "/usr/local/bin/daedalus-agent",
              args:         ["uninstall"],
              sudo:         true,
              must_succeed: false,
            },
            launchctl: [
              "me.toscanini.daedalus-agent",
              "me.toscanini.daedalus-agent-tray",
            ]

  zap trash: [
    "/Library/Application Support/daedalus-agent",
    "~/Library/Application Support/daedalus-agent",
    "~/Library/Logs/daedalus-agent",
  ]

  caveats <<~EOS
    Open Daedalus Agent from Applications once: one administrator prompt
    installs its service, then "Log in…" in the menu bar joins your box.
    From then on it updates itself.
  EOS
end
