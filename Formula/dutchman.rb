class Dutchman < Formula
  desc "Converts native CAD designs into SolidCraft designs"
  homepage "https://github.com/dutchman-cad/dutchman"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/dutchman-cad/homebrew-tap/releases/download/dutchman-0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:  "325dc7939aa214f5621d25b74b465e194155aba1b772a494f44a07074ea5e214"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "325dc7939aa214f5621d25b74b465e194155aba1b772a494f44a07074ea5e214"
    sha256 cellar: :any_skip_relocation, sonoma:        "31fc4145431746883f03ca9d771d2c4b409d33172ab3c137480ea2db799e6e41"
    sha256 cellar: :any_skip_relocation, big_sur:       "31fc4145431746883f03ca9d771d2c4b409d33172ab3c137480ea2db799e6e41"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "86cd6395fe0f89eca31a03b5e8d5fd27b10851414b2026ed9412a763dccc9675"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "252a4036de0256ab4eeca39e9cd5cf30e4e935ad804e30e305d0702405f4d359"
  end

  on_macos do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.3.0/dutchman-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "b39d524ea5655e728fb8dbb154aba09fa010e88f151177668f6e48530fa4b234"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.3.0/dutchman-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "7ad2c156af94b7e893b95cc375369e5647212fb2f980db9a61d3b75dc7c384fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.3.0/dutchman-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "976624e4136c50852d5d97c28da81d6e3209e60e2def8099a7f3527bfeac45da"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.3.0/dutchman-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "050d15cf1698250d9e954abf3f5a94241a46a01c568c1861921291ed8fe717d8"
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
