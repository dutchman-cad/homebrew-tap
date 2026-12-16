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
    sha256 cellar: :any_skip_relocation, arm64_sonoma:  "d33a3362e6348680c4bd725cfa1983c5ef60ce8739f414ef298187413e87dd8e"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d33a3362e6348680c4bd725cfa1983c5ef60ce8739f414ef298187413e87dd8e"
    sha256 cellar: :any_skip_relocation, sonoma:        "0bd00a2d159d14b64051333ba586e925629ef30ec827253787631af7d071995b"
    sha256 cellar: :any_skip_relocation, big_sur:       "0bd00a2d159d14b64051333ba586e925629ef30ec827253787631af7d071995b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "1e336698babc486def47acceee0b2a140ba83a73f0896dc928f9b520de221aac"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "3022b842ef543bc741d5fc86abf60993e724e63e2f47aa4f9b88e0ad58d46892"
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
