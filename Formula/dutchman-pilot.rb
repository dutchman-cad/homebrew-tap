class DutchmanPilot < Formula
  desc "Drives SolidCraft from plain-language requests"
  homepage "https://github.com/dutchman-cad/pilot"
  license "Apache-2.0"

  livecheck do
    url :stable
    regex(/^v?(\d+\.\d+\.\d+(?:-[0-9A-Za-z.-]+)?)$/i)
    strategy :github_releases do |json, regex|
      releases = json.reject { |release| release["draft"] || release["tag_name"] == "nightly" }
      stable = releases.reject { |release| release["prerelease"] }
      releases = stable unless stable.empty?
      releases.filter_map { |release| release["tag_name"]&.[](regex, 1) }
    end
  end

  bottle do
    root_url "https://github.com/dutchman-cad/homebrew-tap/releases/download/dutchman-pilot-0.1.0-beta.10"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:  "b37677115040fbd3c2b86dca812569ed090888d6d70c3074781f155c1d78105b"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "b37677115040fbd3c2b86dca812569ed090888d6d70c3074781f155c1d78105b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "b68bb712547044f5d406c5334b9ab069d15ee0fb147ef536572a2205eb4a5dff"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "aa63faefe71ecbc9f526c9aa2dde7534841cf3eb49f506b17135988af9faa217"
  end

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/dutchman-cad/pilot/releases/download/v0.1.0-beta.10/pilot-0.1.0-beta.10-aarch64-macos.tar.gz"
      sha256 "4259d07673101d76d6b275e3941a1864c03620e58543d79ce1383a1995f5540f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dutchman-cad/pilot/releases/download/v0.1.0-beta.10/pilot-0.1.0-beta.10-aarch64-linux.tar.gz"
      sha256 "397904ecef55eb9fac5e6c0672c9be91fedb89e238e1f69edfd7a155eb63116a"
    end

    on_intel do
      url "https://github.com/dutchman-cad/pilot/releases/download/v0.1.0-beta.10/pilot-0.1.0-beta.10-x86_64-linux.tar.gz"
      sha256 "45b2543db9deea306a977036b85bb8248c7301027407d432c9f3c2bba4697476"
    end
  end

  def install
    bin.install "dutchman-pilot", "dutchman-pilot-eval"
    prefix.install "LICENSE", "NOTICE"
  end

  def caveats
    <<~EOS
      On macOS, Pilot is built for Apple silicon only.
      `brew install dutchman-cad/tap/dutchman` adds the `dutchman` command, with `dutchman pilot`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dutchman-pilot --version")
  end
end
