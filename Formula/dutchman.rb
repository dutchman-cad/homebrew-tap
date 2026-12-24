class Dutchman < Formula
  desc "Converts native CAD designs into SolidCraft designs"
  homepage "https://github.com/dutchman-cad/dutchman"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/dutchman-cad/homebrew-tap/releases/download/dutchman-0.6.4"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:  "c7bec365bad31aa702705919a627b4edc4e00af9681abb24b310bf055990b0eb"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "c7bec365bad31aa702705919a627b4edc4e00af9681abb24b310bf055990b0eb"
    sha256 cellar: :any_skip_relocation, sonoma:        "5ce191aa6dc395503ae8fdd8cc38fd371d10c2bc4ca03dbd7a9acba2f8faf23a"
    sha256 cellar: :any_skip_relocation, big_sur:       "5ce191aa6dc395503ae8fdd8cc38fd371d10c2bc4ca03dbd7a9acba2f8faf23a"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "0635c3eee427709840379d2820a43a775a1143986e566bcfdb3b0f864d3ffd78"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "5847bd2f313ab6961cd451f57eb7f991dcddd60a8ee24093956ddffb0a2449f1"
  end

  on_macos do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.4/dutchman-0.6.4-aarch64-apple-darwin.tar.gz"
      sha256 "8ae7e5d4bccbe28375491a697dd3005fbffc882eba6521c54f83ba774b3ee760"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.4/dutchman-0.6.4-x86_64-apple-darwin.tar.gz"
      sha256 "f3d58bb71558a95849811aa1a1afd163dfdde46dd471365782f45965abb4c01c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.4/dutchman-0.6.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e14f2efe200a3f295d39e6b529d1039e54770c6a01d0f770bc62372b1ecbb4ed"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.4/dutchman-0.6.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "760815c65617781c8ba6c18dc796ab13132a01d66736621894bc1d3731a8eeb0"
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
