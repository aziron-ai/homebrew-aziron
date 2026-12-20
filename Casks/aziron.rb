cask "aziron" do
  arch arm: "arm64", intel: "x64"

  version "0.2.8"
  sha256 arm:   "436e5aa12728288f3528bc002d3b79bc523604ac2223f88d8e3e21baab9d97e1",
         intel: "5006292ece18024f76995c7854e2f0e89a3edb5e546bcfa83f311faeb5d29521"

  url "https://github.com/aziron-ai/aziron/releases/download/v#{version}/Aziron-#{version}-#{arch}.dmg",
      verified: "github.com/aziron-ai/aziron/"
  name "Aziron"
  desc "Desktop app for Aziron"
  homepage "https://www.aziro.com"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Aziron.app"

  zap trash: [
    "~/Library/Application Support/Aziron",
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
