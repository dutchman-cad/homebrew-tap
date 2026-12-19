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
    sha256 cellar: :any_skip_relocation, arm64_sonoma:  "84706284db2ac0682d0f219834cd09ad16776d3834b425d1d5a81e6476df8162"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "84706284db2ac0682d0f219834cd09ad16776d3834b425d1d5a81e6476df8162"
    sha256 cellar: :any_skip_relocation, sonoma:        "aa578fcd5c39a0314b0ae7b4b3d688e380650e44e7ae9121301e50bab11627ed"
    sha256 cellar: :any_skip_relocation, big_sur:       "aa578fcd5c39a0314b0ae7b4b3d688e380650e44e7ae9121301e50bab11627ed"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "8c05d4bd3d8318778300b4212976952280bcf52ebacf1a72e50a388a91ebe0ef"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "3fc3169fe4c2a9c3e9c4b45b2f7bf6e0548bad83d6bb91f5e89ad2a38107fc61"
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
