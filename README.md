# homebrew-hearthru

Official Homebrew tap for [HearThru](https://github.com/Yi0027/HearThru) — real-time ambient microphone pass-through for macOS with ANE noise reduction, keyboard suppression, and smart sound alerts.

## Install

```bash
brew tap yi0027/hearthru
brew install --cask yi0027/hearthru/hearthru
```

## Upgrade

```bash
brew upgrade --cask yi0027/hearthru/hearthru
```

## Uninstall

```bash
brew uninstall --cask hearthru
brew untap yi0027/hearthru
```

## Automatic Updates

A GitHub Actions workflow (`.github/workflows/update-cask.yml`) checks [Yi0027/HearThru releases](https://github.com/Yi0027/HearThru/releases) every 5 hours and automatically updates `Casks/hearthru.rb` when a new version is published.

### Manual Update Trigger

```bash
gh workflow run update-cask.yml --repo Yi0027/homebrew-hearthru
```

To force re-hashing even if the version already matches:

```bash
gh workflow run update-cask.yml --repo Yi0027/homebrew-hearthru -f force=true
```
