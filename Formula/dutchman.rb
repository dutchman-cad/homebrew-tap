class Dutchman < Formula
  desc "Converts native CAD designs into SolidCraft designs"
  homepage "https://github.com/dutchman-cad/dutchman"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/dutchman-cad/homebrew-tap/releases/download/dutchman-0.6.1"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:  "101b9adb85f7d1abba5f1e56abe189a9c2a3d8af99734f38bafad31c2a319100"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "101b9adb85f7d1abba5f1e56abe189a9c2a3d8af99734f38bafad31c2a319100"
    sha256 cellar: :any_skip_relocation, sonoma:        "1c38b8c781f3961a453ed942678c6a5ca3f55b49717fb7fe1d8833aae02d5822"
    sha256 cellar: :any_skip_relocation, big_sur:       "1c38b8c781f3961a453ed942678c6a5ca3f55b49717fb7fe1d8833aae02d5822"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "87422a9553885ff73bdee0753dc94826c23e974026acd50306841a810056aca7"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "08b517603bcfe7bdb170d0c5cf19eb3adb5ea80887135a6640b2f60a6aa18b5f"
  end

  on_macos do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.1/dutchman-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "abf453ee237a2bd6c3a651eddc6a1018705d1b299a282eb50923b12ca987c18a"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.1/dutchman-0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "d9940beca987e3817ba4396a993cb10a9ff11492c2908a77dcb747836693299e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.1/dutchman-0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "21d325c1eb37a2afbb07c405b39678ea504b04777c6166ae065a70379868704a"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.6.1/dutchman-0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5d8963d02780ea00928ff99de13132a405134c85c2c84002e702fb5927944254"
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
