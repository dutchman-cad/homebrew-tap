class Dutchman < Formula
  desc "Converts native CAD designs into SolidCraft designs"
  homepage "https://github.com/dutchman-cad/dutchman"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/dutchman-cad/homebrew-tap/releases/download/dutchman-0.5.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:  "9df557a4d71d4ffd5564997a7ffe9a9eed3493823324e8d3bb8ceab7e254f946"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "9df557a4d71d4ffd5564997a7ffe9a9eed3493823324e8d3bb8ceab7e254f946"
    sha256 cellar: :any_skip_relocation, sonoma:        "2fe92a8d540c5d12506385b53b830ea2cd2d76b818e7af791822adb559767114"
    sha256 cellar: :any_skip_relocation, big_sur:       "2fe92a8d540c5d12506385b53b830ea2cd2d76b818e7af791822adb559767114"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "74508fe1cd641b7046c893e22a4a3f7db9dd4245174d5359beda8d2cacad08a7"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "82dcae55c22484519a75800a58b5e61c1812952fe76927a1eead8fc812eb08d3"
  end

  on_macos do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.5.0/dutchman-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "9d7f4e74ddec662f4f27cffcbac3f5b4be1045f1ba1a14fc8cc52b5d98d0dab7"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.5.0/dutchman-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "44c287fcf8801719012656a9ad8d6b3e2b5ecadf30ab252b6a7c0bdf78c23f67"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.5.0/dutchman-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "903dc713f658f4aa3b9297f8abca934ff12de2eddf66c57e2f4ec8ebdbca933b"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.5.0/dutchman-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2210632c84613cf5f5502e5a7d539177edd40e0ff17d0f3b4c395713c5d6291b"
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
