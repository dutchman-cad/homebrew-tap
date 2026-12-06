class Dutchman < Formula
  desc "Converts native CAD designs into SolidCraft designs"
  homepage "https://github.com/dutchman-cad/dutchman"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/dutchman-cad/homebrew-tap/releases/download/dutchman-0.5.1"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:  "d1645e1c504866e4f660776fd13b2cb925c94ed91b16a821c67289222c47a8f9"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d1645e1c504866e4f660776fd13b2cb925c94ed91b16a821c67289222c47a8f9"
    sha256 cellar: :any_skip_relocation, sonoma:        "e4c8bd62e49a5c715c3691cc3a8eb7923965ce78e94ae62427bd0a47511936f9"
    sha256 cellar: :any_skip_relocation, big_sur:       "e4c8bd62e49a5c715c3691cc3a8eb7923965ce78e94ae62427bd0a47511936f9"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "5a3f21f0daa3148bf6d3e33b0937971f2956082de236daa651d90c9a617dbec3"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "cb2d4c7e334892dd4c7a32e67f5b114a1fd6269361238371505f300e99a615ae"
  end

  on_macos do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.5.1/dutchman-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "51504ff63704e390de763c126a77f2ada2ab7e1014d25f088c68f0d15ef480b8"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.5.1/dutchman-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "fe2b05d2ac2b55259d9a050c54c8538f9c89ac4df68be783601e08274e6d6449"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.5.1/dutchman-0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2c82aa386c22996afd5205d7d9b67bafd2850a01195527532c511e002feaa239"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.5.1/dutchman-0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "113bcae2d442b5217fc0205ca891429dc990772022b767780b156202693c9589"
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
