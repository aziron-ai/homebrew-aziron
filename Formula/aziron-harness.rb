class AzironHarness < Formula
  desc "Aziron Local harness: one gateway on this computer for AI coding tools"
  homepage "https://www.aziro.com"
  version "2.0.12"
  license :cannot_represent

  livecheck do
    url "https://github.com/aziron-ai/harness/releases/latest"
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/aziron-ai/harness/releases/download/v#{version}/harness-#{version}-darwin-arm64.gz"
      sha256 "7cc55f5b4b59fd46bd834f03166d0e6ca3e152602e4c575f1b25c29bc8da764f"
    end
    on_intel do
      url "https://github.com/aziron-ai/harness/releases/download/v#{version}/harness-#{version}-darwin-amd64.gz"
      sha256 "3ebd174ac9b58c869b7d3bec5754be0f5557da4c5602abfbc0b25c7ac9538949"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/aziron-ai/harness/releases/download/v#{version}/harness-#{version}-linux-arm64.gz"
      sha256 "bb63dd3388ad36275cbb5451cab13b485bb6c7052bc1e0a60db2bf40a7ae7671"
    end
    on_intel do
      url "https://github.com/aziron-ai/harness/releases/download/v#{version}/harness-#{version}-linux-amd64.gz"
      sha256 "227ba078bb89f661db5be6c6e110a2d2877c55a409702ab29c73cc44e98efda2"
    end
  end

  def install
    program = Dir["harness-*"].first
    odie "the harness program is missing from the download" if program.nil?
    bin.install program => "harness"
  end

  def caveats
    <<~EOS
      There is one Aziron Local harness per computer. If the Aziron app (or npm or pip)
      already set one up, use that one, or stop and uninstall it before `harness start`.
    EOS
  end

  test do
    assert_match "Aziron local harness", shell_output("#{bin}/harness version")
  end
end
