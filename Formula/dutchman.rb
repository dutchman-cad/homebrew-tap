class Dutchman < Formula
  desc "Converts native CAD designs into SolidCraft designs"
  homepage "https://github.com/dutchman-cad/dutchman"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/dutchman-cad/homebrew-tap/releases/download/dutchman-0.5.3"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:  "16041fada47829284d42999f05fad0b74ea63fc295c0416174fd743a3192f6b8"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "16041fada47829284d42999f05fad0b74ea63fc295c0416174fd743a3192f6b8"
    sha256 cellar: :any_skip_relocation, sonoma:        "3f10374565d12436052c581bf434de968a018211622ad9ea25946d5a452cf742"
    sha256 cellar: :any_skip_relocation, big_sur:       "3f10374565d12436052c581bf434de968a018211622ad9ea25946d5a452cf742"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "05f437a448a619a3df9f81128926e31b23d56ccd2d5cf237c3d7cf97610d5f1b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "220fa071d4a83ffefb38cc558872ba313c06c88fd58072fe07ca1dad4486adf5"
  end

  on_macos do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.5.3/dutchman-0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "2aba9b2fe70c171d681dd1eb06194939b208ddf53624ec5eacf9f18a307d99c3"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.5.3/dutchman-0.5.3-x86_64-apple-darwin.tar.gz"
      sha256 "418afb5c4355841018535d7430559f1d6d3cf9975be3b04b216ea02a7b1bb2ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.5.3/dutchman-0.5.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c5dc3fb8a55d23c149ee398225fa6e52161abe54c83d86a1f22c9195a993bc6c"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.5.3/dutchman-0.5.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f257e027e314393bc09aee626993d4e6166f3dfd7ed86b2bc81ae80f1ddaae7"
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
