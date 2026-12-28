cask "inquiline-native" do
  version "1.4"
  sha256 "7b9361a9938bda4cc9dd6b6fba8e004c69e33e06f2746721c3962599a3d459bb"

  url "https://github.com/inquiline-app/inquiline-native/releases/download/v#{version}/Inquiline-Native-#{version}-arm64.dmg"
  name "Inquiline Native"
  desc "Installs Google's desktop Android next to the Mac's own system"
  homepage "https://github.com/inquiline-app/inquiline-native"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Inquiline Native.app"

  # The app's record of the installed Android stays: Remove… needs it.
  zap trash: [
    "~/Library/Caches/org.inquiline.native",
    "~/Library/HTTPStorages/org.inquiline.native",
    "~/Library/Logs/Inquiline Native",
    "~/Library/Preferences/org.inquiline.native.plist",
    "~/Library/WebKit/org.inquiline.native",
  ]

  caveats <<~EOS
    Installing Android changes your Mac's disk. Have a backup first and read
      https://github.com/inquiline-app/inquiline-native#before-you-install

    Uninstalling this cask doesn't remove Android. To remove Android, open the
    app and choose Remove… before you uninstall it. Don't erase its disks in
    Disk Utility.
  EOS
end
