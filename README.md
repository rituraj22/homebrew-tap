# Homebrew Tap

Official Homebrew tap for [ChatFrame](https://github.com/rituraj22/ChatFrame).

## Install ChatFrame

```bash
brew install --cask rituraj22/tap/chatframe
xattr -dr com.apple.quarantine /Applications/ChatFrame.app
```

> If Homebrew asks you to trust the tap first:
> ```bash
> brew tap rituraj22/tap && brew trust rituraj22/tap
> brew install --cask rituraj22/tap/chatframe
> xattr -dr com.apple.quarantine /Applications/ChatFrame.app
> ```

## Upgrade

```bash
brew upgrade --cask chatframe
```
