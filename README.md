# Groat Terminal for Homebrew

Installs [Groat Terminal](https://github.com/JayPrIO/groat-app), a native macOS market terminal. Needs an Apple Silicon Mac with macOS 15 or later.

| Version | Install |
|---|---|
| Stable | `brew install --cask jayprio/groat/groat` |
| Beta | `brew install --cask jayprio/groat/groat@beta` |

The stable one appears with the first stable release. Until then, use the beta. Only one can be installed at a time.

**First launch:** macOS will probably block it, because the app is not registered with Apple. Open System Settings, Privacy & Security, and click Open Anyway.

**Update:** `brew update && brew upgrade --cask groat` (or `groat@beta`)

**Remove:** `brew uninstall --cask groat`. Add `--zap` to also delete your settings, saved data and downloaded AI models. API keys are kept in the macOS Keychain: to remove them too, use Settings, Delete all data in the app first.

## How it stays up to date

A workflow checks for new Groat releases every hour and updates the files in `Casks`, using the checksums GitHub records for each release. To update straight away, run the Update workflow by hand, or `scripts/update.sh` locally. To change what is in the casks, edit `scripts/cask.rb.template`.
