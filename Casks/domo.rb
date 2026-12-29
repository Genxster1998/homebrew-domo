cask "domo" do
  arch arm: "arm64", intel: "x86_64"

  version "2.6"
  sha256 arm:   "15fe8338a5d3f5944207b943e1f4c24363ccf8056010fcf2d2645c51fb9865b9",
         intel: "344e6f20a5cb663de29fa8a5fe0cc20f00dc0c273326a60d589d1f8b1b6e0ab9"

  url "https://github.com/Genxster1998/D0M0/releases/download/v#{version}/Domo-#{version}-#{arch}.dmg"
  name "Domo"
  desc "Android phone's screen, apps, messages, files and clipboard"
  homepage "https://github.com/Genxster1998/D0M0"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Domo.app"

  uninstall quit: "com.genx.domo"

  # Not the whole folder in Application Support: phones are mounted in it.
  zap trash: [
    "~/Library/Application Support/Domo/certificate.pem",
    "~/Library/Application Support/Domo/Contacts",
    "~/Library/Application Support/Domo/Dock",
    "~/Library/Application Support/Domo/hotspots.sealed",
    "~/Library/Application Support/Domo/identity.sealed",
    "~/Library/Caches/com.genx.domo",
    "~/Library/Caches/com.genx.domo.Update",
    "~/Library/Caches/DomoIncoming",
    "~/Library/HTTPStorages/com.genx.domo.Update",
    "~/Library/HTTPStorages/com.genx.domo.Update.binarycookies",
    "~/Library/Logs/Domo",
    "~/Library/Preferences/com.genx.domo.plist",
    "~/Library/Preferences/com.genx.domo.Update.plist",
  ]

  caveats <<~EOS
    Apple hasn't checked Domo. If macOS blocks it the first time, allow it in
      System Settings > Privacy & Security

    The phone's screen and apps need adb, or Shizuku on the phone:
      brew install --cask android-platform-tools
  EOS
end
