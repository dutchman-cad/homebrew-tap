class Dutchman < Formula
  desc "Converts native CAD designs into SolidCraft designs"
  homepage "https://github.com/dutchman-cad/dutchman"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/dutchman-cad/homebrew-tap/releases/download/dutchman-0.4.1"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:  "6683b0616b7f60397e0db1a7fb556e5777c4974fbc8fd6a2c173b092a0fdb1c0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "6683b0616b7f60397e0db1a7fb556e5777c4974fbc8fd6a2c173b092a0fdb1c0"
    sha256 cellar: :any_skip_relocation, sonoma:        "ac441262260b2b6df2a0cfa7dbe2634742984c06fe9655d4553a78151473d6de"
    sha256 cellar: :any_skip_relocation, big_sur:       "ac441262260b2b6df2a0cfa7dbe2634742984c06fe9655d4553a78151473d6de"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "3023eb18f6a7645caa459c3c66ed04a626cadeccda6df6e6f60d7bea935f7166"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "8dd7e8e193a376e91410964e59d9897f693ff22e4230e5425c4a782c3ac2fc7b"
  end

  on_macos do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.4.1/dutchman-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "5a38d886a3c1c7352fe1a17c1e775ff3e8bc025df87a0a6eee7e7236afd193d8"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.4.1/dutchman-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "77c5b2e06adcb9aaf1eb5fa5319c3ca3b290c683ecceb57f784897c18cf89475"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.4.1/dutchman-0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d450710b37ce31293fe46f8b19631881f47a8bfff3a95287078ee6cb60e76585"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.4.1/dutchman-0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4a2579458199b05f5c2d8689ea6d6a22869b699152e66bfdd5c4635650e0b77"
    end
  end

  def install
    bin.install "dutchman", "dutchman-mcp", "dutchman-gui"
    prefix.install "LICENSE", "NOTICE", "README.md", "licences"
  end

  def caveats
    on_macos do
      <<~EOS
        This adds the commands. For the Dutchman Convert app in Applications and Launchpad:
          brew install --cask dutchman-cad/tap/dutchman-convert
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dutchman --version")
  end
end
