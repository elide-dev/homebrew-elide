class Elide < Formula
  desc "Fast runtime, compiler and toolchain for JVM, JavaScript and Python"
  homepage "https://elide.dev"
  version "1.6.4+20261129"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_releases
    # Deliberately matches only `<semver>+<datestamp>` nightly tags. Revisit once
    # we have stable releases.
    regex(/^(\d+(?:\.\d+)+\+\d+)$/i)
  end

  on_macos do
    # Only Apple Silicon archives are published upstream.
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/elide-dev/elide/releases/download/#{version}/elide.macos-arm64.txz"
      sha256 "9bdd95975eb99ae2b5ce7aa8805b385aaa3129aa96993bf4e7dfddc98a4dcf2a"
      resource "python" do
        url "https://github.com/elide-dev/elide/releases/download/1.6.4+20261129/elide.python.macos-arm64.txz"
        sha256 "a114d06121f20de74df959d4f95d38e618ab5e756171e9453e728746db064a92"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elide-dev/elide/releases/download/#{version}/elide.linux-arm64.txz"
      sha256 "0b4342f488d0dc5641f01dbeda859b9ec7a76a05a61a313e2012d6f8f22753a1"
      resource "python" do
        url "https://github.com/elide-dev/elide/releases/download/1.6.4+20261129/elide.python.linux-arm64.txz"
        sha256 "419de2b5519f39d15661716455621d7ccca68e2ae84c2f7e168a7a0fd840f265"
      end
    end
    on_intel do
      url "https://github.com/elide-dev/elide/releases/download/#{version}/elide.linux-amd64.txz"
      sha256 "30f514b4bd86ccfe43f23bf85e74583c8ae9c7f23a5c2fe6685fbc2c4a5ace2c"
      resource "python" do
        url "https://github.com/elide-dev/elide/releases/download/1.6.4+20261129/elide.python.linux-amd64.txz"
        sha256 "55437e491e4342fac57c54b6e5cd1f6c18546094614f2247ccade459c092fdf2"
      end
    end
  end

  def install
    # A ~600MB debug build of the same binary; not needed to run Elide.
    rm "bin/elide.debug" if File.exist?("bin/elide.debug")

    resource("python").stage { cp_r Dir["*"], buildpath }
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/elide"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/elide --version")
  end
end
