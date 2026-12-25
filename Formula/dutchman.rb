class Dutchman < Formula
  desc "Converts native CAD designs into SolidCraft designs"
  homepage "https://github.com/dutchman-cad/dutchman"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/dutchman-cad/homebrew-tap/releases/download/dutchman-0.6.5"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:  "1806fd035c4c5ea07e0549930f1ffb1a24216e1c554df2555c0f38f6045f3c70"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "1806fd035c4c5ea07e0549930f1ffb1a24216e1c554df2555c0f38f6045f3c70"
    sha256 cellar: :any_skip_relocation, sonoma:        "915374b5ea65df571a8c9a64842e4896e0684e082f7c1b0f0b46d4fecee5e607"
    sha256 cellar: :any_skip_relocation, big_sur:       "915374b5ea65df571a8c9a64842e4896e0684e082f7c1b0f0b46d4fecee5e607"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "af97e029bcdff864aa375276fbfd69fd9145a97337a101ebd64750cf65c45852"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "d4ceeb8f3f923bb8c8a91be12bbda46f1d7f2ec80eba0760539f0d9c7105edb0"
  end

  on_macos do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.5/dutchman-0.6.5-aarch64-apple-darwin.tar.gz"
      sha256 "bda4d4a6d8d9a62b7e62053d017b317acd2321b749251e9bad29350d0ed5cf87"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.5/dutchman-0.6.5-x86_64-apple-darwin.tar.gz"
      sha256 "f0b508024ffbd1f2b8843531776f97d14610a28c08882fb91982d282651450f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.5/dutchman-0.6.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7804624360e91a001833580a1f0006461cd62288c420619ee02f6247571eae48"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.5/dutchman-0.6.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eb5141815879fccb7c6d0e1596472e88b5859e774d4faa970cb92a2e91d12795"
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
