# Forrest Technologies Homebrew Tap

Homebrew formulae and casks for [For-Rest](https://github.com/Forrest-Technologies/for-rest) — the local-first, code-first API workbench.

## Install

```bash
brew install --cask --no-quarantine forrest-technologies/tap/for-rest
```

`--no-quarantine` is recommended because For-Rest is currently distributed unsigned (no Apple Developer certificate yet). Without it, macOS Gatekeeper will block the first launch until you right-click the app in `/Applications` and choose **Open**.

## Upgrade

The cask tracks the latest GitHub release. To update:

```bash
brew reinstall --cask --no-quarantine for-rest
```

## Uninstall

```bash
brew uninstall --cask for-rest
```

Add `--zap` to also remove local app data.

## License

MIT — see the [For-Rest repository](https://github.com/Forrest-Technologies/for-rest).
