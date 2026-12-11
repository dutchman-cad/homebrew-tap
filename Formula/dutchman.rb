class Dutchman < Formula
  desc "Converts native CAD designs into SolidCraft designs"
  homepage "https://github.com/dutchman-cad/dutchman"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/dutchman-cad/homebrew-tap/releases/download/dutchman-0.5.2"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:  "6648d641d520b0f356bb1a3dc6d31ccac90275e374fc96828c4a42d41b3613d8"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "6648d641d520b0f356bb1a3dc6d31ccac90275e374fc96828c4a42d41b3613d8"
    sha256 cellar: :any_skip_relocation, sonoma:        "ce7b20766d4329b8d14bb808e68b6ec49d3386ef56e90670bd7ea3d4c903f49f"
    sha256 cellar: :any_skip_relocation, big_sur:       "ce7b20766d4329b8d14bb808e68b6ec49d3386ef56e90670bd7ea3d4c903f49f"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "f29a85fda425d30964d623dfe94412e4167503a7894e056ddad3dc3a52e4613b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "6e0a99f1c6a930a2c50219600a133fc4c4bd9a11681000724979852625b3f9f4"
  end

  on_macos do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.5.2/dutchman-0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "5e24b795c716f0c94de10a6632438085a9544a31de695d633ef21575512567d6"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.5.2/dutchman-0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "94b00566f83da2392d99703e10149b50d35c743193c200d9fab7cef24057584d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.5.2/dutchman-0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e30d8f72d38fd7e8e4652ee03c381b1ce6d532e475c04e104e5aaa838c56e5c1"
    end

    on_intel do
      url "https://github.com/dutchman-cad/dutchman/releases/download/v0.5.2/dutchman-0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "53af51b201ac8d6d4a4d217509d593342a23b9d28f56eb8e17d196e6561f2161"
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
