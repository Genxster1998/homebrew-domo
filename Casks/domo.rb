cask "domo" do
  arch arm: "arm64", intel: "x86_64"

  version "2.7"
  sha256 arm:   "a57984c9036dbfcacf3e9cddc3b0bc0dcac6b5e86db4ed0b03e0df3ee0407020",
         intel: "78ddf49abbcb1f8bfa7da8833e82e6fbbe250621e4635a22cc34955be1660415"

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
    "~/Library/Application Support/Domo/Unlock",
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

    The phone's screen and apps need Shizuku on the phone. Without it, adb:
      brew install --cask android-platform-tools
  EOS
end
