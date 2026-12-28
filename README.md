# homebrew-tap

```bash
brew install --cask a1ex-var1amov/tap/opencast
brew install --cask a1ex-var1amov/tap/dockbar
```

The OpenCast cask is filled in from a notarized `./release.command` build (version + sha256 of the universal dmg). Until a GitHub Release exists with that dmg, the cask sha256 is a placeholder and `brew install` will fail checksum verification.
