cask "aziron" do
  arch arm: "arm64", intel: "x64"

  version "0.2.10"
  sha256 arm:   "f5374e0d9fea5bce4d899cf703abcb5a61b97e5cd2882a8febbd8a8d7b23da2c",
         intel: "a4f862988fd7cd339665982790bc096fbc7e9ea575491ba5b163c639b42a1c84"

  url "https://github.com/aziron-ai/aziron/releases/download/v#{version}/Aziron-#{version}-#{arch}.dmg"
  name "Aziron"
  desc "Desktop app for Aziron"
  homepage "https://www.aziro.com"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Aziron.app"

  zap trash: [
    "~/Library/Application Support/Aziron/Desktop",
    "~/Library/Application Support/Aziron Desktop",
    "~/Library/Caches/Aziron Desktop",
    "~/Library/Caches/com.aziro.aziron.desktop",
    "~/Library/Preferences/com.aziro.aziron.desktop.plist",
    "~/Library/Saved Application State/com.aziro.aziron.desktop.savedState",
  ]

  caveats do
    <<~EOS
      This build of Aziron is not signed or notarized by Apple, so macOS may refuse
      to open it the first time. Open System Settings > Privacy & Security and choose
      "Open Anyway" once. The installer is checked against the SHA-256 in this cask.
      Your own files under ~/.aziron are not removed when you uninstall.
    EOS
  end
end
