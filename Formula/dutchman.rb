class Dutchman < Formula
  desc "Converts native CAD designs into SolidCraft designs"
  homepage "https://github.com/dutchman-cad/dutchman"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/dutchman-cad/homebrew-tap/releases/download/dutchman-0.6.2"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:  "cb13e55c43184d4a8989d5d14439eb1ef2f27aee3265d55c06faf3c2ac04f815"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "cb13e55c43184d4a8989d5d14439eb1ef2f27aee3265d55c06faf3c2ac04f815"
    sha256 cellar: :any_skip_relocation, sonoma:        "4c1e758dd2f28eeacc72a569e8369ff320e05118fd93d4a06f8fe17cbca9635d"
    sha256 cellar: :any_skip_relocation, big_sur:       "4c1e758dd2f28eeacc72a569e8369ff320e05118fd93d4a06f8fe17cbca9635d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "71cd7daa3e7bce5b0dd754586ca7d8e8dd51c2a0e6a034b086701e192806a0ee"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "048983bab692c442d75181265c7f52df0237051bd9e207ded5f46943d8472135"
  end

  on_macos do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.2/dutchman-0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "003777b8f45acf1d5b6d344b70df33bd241ff68cc8469113162f3272aae449bb"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.2/dutchman-0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "bef54ab0de1c17f98cd4ab5bdc8c6110db05d818ee44f5417a831b8650a7da6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.2/dutchman-0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8101a8704e47800954d55445760072d2d169f979d319b768a98598623ef08242"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.2/dutchman-0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9182d26e898b7f80acc51f90d07737824a7d7fb68abd4aa2f3094efff1d06f30"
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
