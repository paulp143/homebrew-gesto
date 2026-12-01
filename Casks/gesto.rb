cask "gesto" do
  version "0.0.4"
  sha256 "42f1ce1179037d1bdc8042d4bc00739614252e8e128d7a222c81acfb6b49dea1"

  url "https://github.com/paulp143/Gesto/releases/download/v#{version}/Gesto-#{version}.dmg"
  name "Gesto"
  desc "System-wide mouse gestures"
  homepage "https://github.com/paulp143/Gesto"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Gesto.app"

  uninstall quit: "com.gesto.app"

  zap trash: [
    "~/Library/Preferences/com.gesto.app.plist",
    "~/Library/Preferences/com.paulp143.gesto.plist",
    "~/Library/Saved Application State/com.gesto.app.savedState",
  ]

  caveats <<~EOS
    Gesto is not notarized. macOS blocks the first launch:
      1. Open Gesto once and close the warning.
      2. Open System Settings > Privacy & Security and click "Open Anyway".
      3. Grant Accessibility access when Gesto asks.
    Full guide: https://github.com/paulp143/Gesto#first-launch
    The Accessibility entry is not removed by "brew uninstall --zap";
    remove it in System Settings > Privacy & Security > Accessibility.
  EOS
end
