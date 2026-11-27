# Homebrew tap for Thunder WiFi Switcher

Install [Thunder WiFi Switcher](https://github.com/GunturThunder/Thunder-WiFi-Switcher) on macOS with [Homebrew](https://brew.sh):

```bash
brew trust gunturthunder/tap
brew install --cask gunturthunder/tap/thunder-wifi-switcher
```

`brew trust` is needed once: Homebrew only loads apps from taps you've said you trust.

The app isn't signed by Apple, so the first launch needs one extra step: open it once, click **Done**, then go to **System Settings → Privacy & Security** and click **Open Anyway**. After that, the app updates itself.

Homebrew's official list only takes apps signed by Apple, which is why this tap exists.
