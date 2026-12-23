cask "aziron" do
  arch arm: "arm64", intel: "x64"

  version "0.2.11"
  sha256 arm:   "f8884f70abdff328e5ad6696c45c7216cc8c5e5131b8ecc03c1977d0e4159907",
         intel: "7d583d16c49e2614246ef0933f6a0c916adff047f660f6bb463b2b65e7b5e609"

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

      Atlas and the Aziron Local harness are installed separately.
      With Homebrew:
        brew install aziron-ai/aziron/aziron-harness
        brew install --cask aziron-ai/atlas/atlas
      The app's Atlas and Local harness cards offer the same commands.
      Uninstalling Aziron leaves both as they are.
    EOS
  end
end
