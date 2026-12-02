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
    sha256 cellar: :any_skip_relocation, arm64_sonoma:  "58f67358f1651cb5c31761d06afb9586a02353bf8301950acf8ab0c631d829ff"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "58f67358f1651cb5c31761d06afb9586a02353bf8301950acf8ab0c631d829ff"
    sha256 cellar: :any_skip_relocation, sonoma:        "77e6b6cb900df355a0bf6d9d46e9f5a1662bdefa19a6566946e8d4891b3b24a9"
    sha256 cellar: :any_skip_relocation, big_sur:       "77e6b6cb900df355a0bf6d9d46e9f5a1662bdefa19a6566946e8d4891b3b24a9"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c43afe118c21277da70f845fa0ce71a02dbff8e8732e65a10b6eed3895b80294"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "b8212304f7c020f70a37d0b461e01824ebe9215ee01ba3b154329982c86d6d2e"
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
