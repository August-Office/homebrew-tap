<img src="assets/icon.png" width="96" height="96" alt="">

# August Office Homebrew tap

Homebrew casks for apps made by August Office.

```sh
brew tap august-office/tap
brew trust august-office/tap
brew install --cask skills-atlas
```

Recent Homebrew versions only load casks from taps you trust, so `brew trust` is needed once.
Older versions don't have the command; skip that line.

| Cask | App |
|------|-----|
| `skills-atlas` | [Skills Atlas](https://github.com/August-Office/skills-atlas): see which coding agents can read each skill on your Mac |

Skills Atlas updates itself through Sparkle, so `brew upgrade` skips it unless you pass `--greedy`.

## Updating a cask

Every Skills Atlas release has the finished cask attached as `skills-atlas.rb`. After publishing a release:

```sh
gh release download v<version> -R August-Office/skills-atlas -p skills-atlas.rb -D /tmp/cask
cp /tmp/cask/skills-atlas.rb Casks/skills-atlas.rb
brew style --fix Casks/skills-atlas.rb
brew audit --cask --online august-office/tap/skills-atlas
```

Commit and push the change. See
[RELEASING.md](https://github.com/August-Office/skills-atlas/blob/main/docs/RELEASING.md#homebrew) for the full release steps.
