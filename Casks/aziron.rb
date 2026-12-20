cask "aziron" do
  arch arm: "arm64", intel: "x64"

  version "0.2.9"
  sha256 arm:   "1899e96b641fbbf08208d32cab4705493343888360742bf187f7e57d3aa7b432",
         intel: "8a01a7e28da38d7c9331eabd530eb0078ea7fa406ed3dc62e2c7589b78c61741"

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
