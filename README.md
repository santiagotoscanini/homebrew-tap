# homebrew-tap

```sh
brew tap santiagotoscanini/tap
brew install --HEAD santiagotoscanini/tap/hydra
brew upgrade --fetch-HEAD santiagotoscanini/tap/hydra   # pick up new commits
```

| Formula | |
|---|---|
| [`hydra`](https://github.com/santiagotoscanini/hydra) | Run only the services a git worktree changed, next to one process-compose stack. HEAD-only: it builds `main`. |

The name is qualified on purpose: homebrew-core has an unrelated `hydra`.
