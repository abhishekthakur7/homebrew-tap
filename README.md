# Homebrew tap

## First Mate

[First Mate](https://abhishekthakur7.github.io/firstmate/) is a system monitor for macOS that counts by app, not by process. It needs macOS 26 and Apple silicon.

```sh
brew install --cask abhishekthakur7/tap/first-mate
```

First Mate is not notarised by Apple yet, so macOS blocks it the first time. Open **System Settings**, go to **Privacy & Security** and choose **Open Anyway**.

```sh
brew upgrade --cask first-mate          # update
brew uninstall --cask first-mate        # remove the app
brew uninstall --cask --zap first-mate  # remove its history and settings too
```

Each release of First Mate updates the cask by itself.
