class Dutchman < Formula
  desc "Converts native CAD designs into SolidCraft designs"
  homepage "https://github.com/dutchman-cad/dutchman"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/dutchman-cad/homebrew-tap/releases/download/dutchman-0.4.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:  "d422b76e293e599d49a4510c0637088e7cb7336573b15e452087d39ffcdbc3dc"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d422b76e293e599d49a4510c0637088e7cb7336573b15e452087d39ffcdbc3dc"
    sha256 cellar: :any_skip_relocation, sonoma:        "ca8a461396062c0560bb56280742b4e3b8a2454efb949e302bd7a6903243de41"
    sha256 cellar: :any_skip_relocation, big_sur:       "ca8a461396062c0560bb56280742b4e3b8a2454efb949e302bd7a6903243de41"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "4d0c77a9b405b5fa2e4ee012f999a71b96f6afb888a2334c592ef3ae69fc961e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e307def73dbfbba8a237a532e6713e347eb032d3fdafc414c361b2783a4b3f7a"
  end

  on_macos do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.4.0/dutchman-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "443490982ce078f217779d3aa9a461bdb39d7b693ec9500809fb2d9e59ee1190"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.4.0/dutchman-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "576accd1f6adb9f1a1150a875388e10f6685623da282e0dfe1196d4b24dd789e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.4.0/dutchman-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4d06bcfebeea7daf8da89ba3b29906d31fe9926f18467b379bf391f9ba315f23"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.4.0/dutchman-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "342cf4c3478a3555631e507858bff1eb17e63432a5670837d5b1eb32137a65a1"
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
