class Dutchman < Formula
  desc "Converts native CAD designs into SolidCraft designs"
  homepage "https://github.com/dutchman-cad/dutchman"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/dutchman-cad/homebrew-tap/releases/download/dutchman-0.6.3"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:  "5791800060a81c7da94c6699f057dfc4d2ec6f0de3b46ea16cf47daf4c65f8a4"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "5791800060a81c7da94c6699f057dfc4d2ec6f0de3b46ea16cf47daf4c65f8a4"
    sha256 cellar: :any_skip_relocation, sonoma:        "bbda1974a014a37648ac65beee63766fcf474963de0a8d74700221ab9a707f11"
    sha256 cellar: :any_skip_relocation, big_sur:       "bbda1974a014a37648ac65beee63766fcf474963de0a8d74700221ab9a707f11"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "f7abf9db6e3cf991f5265b7b76d173dc715a06c0e97bc281ef7c92705be8ae79"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "50268aeeff9b1c3d74d7293e2b07dfc18db3fdf95283b33eb86113dac1a2df7c"
  end

  on_macos do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.3/dutchman-0.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "24d33490de9124a4a69498d674ac3b22c8dc67dcfcf27ddc0ad8c49ccef9bc88"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.3/dutchman-0.6.3-x86_64-apple-darwin.tar.gz"
      sha256 "d6764a751d9755fc9b508eef4ae317bbdfc6f0fa98881322405aecdef505a86d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.3/dutchman-0.6.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e4586c8a74dedcc39cca153850262b59c28dbdaba9258be439f0209d2eeda82f"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.3/dutchman-0.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c1bcf647002380c5ba6accf139270fab8ffc49c198404dd88f55fe70a7461714"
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
