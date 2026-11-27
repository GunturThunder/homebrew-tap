cask "thunder-wifi-switcher" do
  version "0.5.1"
  sha256 "2ae377298dbdc3bb1578cae0a574ff2bc71c2e84a0517aa4b4257ab4a0f40857"

  url "https://github.com/GunturThunder/Thunder-WiFi-Switcher/releases/download/v#{version}/Thunder.WiFi.Switcher_#{version}_universal.dmg"
  name "Thunder WiFi Switcher"
  desc "Keeps you on the saved Wi-Fi network with the best internet"
  homepage "https://github.com/GunturThunder/Thunder-WiFi-Switcher"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Thunder WiFi Switcher.app"

  uninstall launchctl: "Thunder WiFi Switcher",
            quit:      "io.github.gunturthunder.thunderwifi"

  zap trash: [
    "~/Library/Application Support/ThunderWiFi",
    "~/Library/Caches/io.github.gunturthunder.thunderwifi",
    "~/Library/LaunchAgents/Thunder WiFi Switcher.plist",
    "~/Library/Logs/ThunderWiFi",
    "~/Library/WebKit/io.github.gunturthunder.thunderwifi",
  ]

  caveats <<~EOS
    Thunder WiFi Switcher isn't signed by Apple, so macOS blocks the first launch.
    Open the app once, click Done, then go to System Settings → Privacy & Security
    and click Open Anyway. The app updates itself after that.
  EOS
end
