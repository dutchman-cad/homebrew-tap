class Dutchman < Formula
  desc "Converts native CAD designs into SolidCraft designs"
  homepage "https://github.com/dutchman-cad/dutchman"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/dutchman-cad/homebrew-tap/releases/download/dutchman-0.6.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:  "09c095bb112e2ca9932661506b460385fe77afba7174fb360b4e5d75e08d848f"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "09c095bb112e2ca9932661506b460385fe77afba7174fb360b4e5d75e08d848f"
    sha256 cellar: :any_skip_relocation, sonoma:        "e81cf2f43fcfe2cfee530750a5b85ad936618c262f553c8f7d6838b8b1667778"
    sha256 cellar: :any_skip_relocation, big_sur:       "e81cf2f43fcfe2cfee530750a5b85ad936618c262f553c8f7d6838b8b1667778"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "0436a7a78aca00124d33a619b30750ce62af2e9b07127f73cd04dd3dd3ac5b70"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "fad84f409bea9994ac9be6a650af6dfa9dd54afb3165f1cb76bc8b5f0130480d"
  end

  on_macos do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.0/dutchman-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "9d464d77e0a46dcd264399aa559bf09188fc45e7847b5e827ca10dab526f90c6"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.0/dutchman-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "d8c1e04340826ccc51c4627e1dee7f22ee3f24c3cbc9d46a4f7ff83e5e0d3f73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.0/dutchman-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "58a5add8e0b9f220401ac14052e102affb9c98e27475251babe70c4d2bf50060"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.0/dutchman-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4c56c7aa1a05c1664b6192be92667136ca72e2689cac4e423e2a4bc0014b9d72"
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
