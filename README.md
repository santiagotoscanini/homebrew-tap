# homebrew-tap

```sh
brew tap santiagotoscanini/tap
```

| | Install | |
|---|---|---|
| [Daedalus Agent](https://daedalus.toscanini.me/) | `brew install --cask daedalus-agent` | Joins a Mac to a Daedalus home server. macOS 13+. Open it once from Applications: one administrator prompt installs its service. |
| [santree](https://santree.toscanini.me/) | `brew install --cask santree` | Codex and Claude Code across a repo's tickets, each in its own worktree. |
| [`hydra`](https://github.com/santiagotoscanini/hydra) | `brew install --HEAD santiagotoscanini/tap/hydra` | Run only the services a git worktree changed, next to one process-compose stack. HEAD-only: it builds `main`. |

Both apps update themselves. `brew upgrade --cask --greedy daedalus-agent
santree` moves them too: the casks follow each project's newest stable
release (`scripts/bump.sh`, run every six hours by `.github/workflows/bump.yml`).
`brew upgrade --fetch-HEAD santiagotoscanini/tap/hydra` picks up new commits
of hydra.

`hydra` is qualified on purpose: homebrew-core has an unrelated `hydra`.
