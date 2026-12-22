class AzironHarness < Formula
  desc "Aziron Local harness: one gateway on this computer for AI coding tools"
  homepage "https://www.aziro.com"
  version "2.0.13"
  license :cannot_represent

  livecheck do
    url "https://github.com/aziron-ai/harness/releases/latest"
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/aziron-ai/harness/releases/download/v#{version}/harness-#{version}-darwin-arm64.gz"
      sha256 "80d02bcc0bf90ff92545616d3d0459ed9cedd6aea715d51ad58d7b0ac9aa4b39"
    end
    on_intel do
      url "https://github.com/aziron-ai/harness/releases/download/v#{version}/harness-#{version}-darwin-amd64.gz"
      sha256 "605fc31a781be0fb12934b7539c8d58ceed19555ed8d8a94ec51bb43028facb9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/aziron-ai/harness/releases/download/v#{version}/harness-#{version}-linux-arm64.gz"
      sha256 "67ed35fe18a03c22094ed7f8d0035f56aa4108ab7a3b0e33b2297ca918179490"
    end
    on_intel do
      url "https://github.com/aziron-ai/harness/releases/download/v#{version}/harness-#{version}-linux-amd64.gz"
      sha256 "1c857ffa9471f5ac7f0fd95fc5f33b8fcfb5df949ae4f5247ffabea478b0b049"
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

      To remove it, stop it and take it off the login items first, then uninstall:
        harness uninstall
        brew uninstall aziron-harness
      Homebrew runs nothing on uninstall: without `harness uninstall` a login item
      that points at nothing stays.
    EOS
  end

  test do
    assert_match "Aziron local harness", shell_output("#{bin}/harness version")
  end
end
