class Elide < Formula
  desc "Fast runtime, compiler and toolchain for JVM, JavaScript and Python"
  homepage "https://elide.dev"
  version "1.7.0+20261203"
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
      sha256 "d56f0cf35fcf1d2e7e9646f562fb410a2a888442effe1192cf902078668f65a8"
      resource "python" do
        url "https://github.com/elide-dev/elide/releases/download/1.7.0+20261203/elide.python.macos-arm64.txz"
        sha256 "8dbc76d6d45c5ecfae3a3c7c620c90ddc7e0b451f43e52f5a79ef817182e65b6"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elide-dev/elide/releases/download/#{version}/elide.linux-arm64.txz"
      sha256 "8c45cbb4d087a1d43d37fe9bca00b3ee332059770c6741492c15fe65f31ac900"
      resource "python" do
        url "https://github.com/elide-dev/elide/releases/download/1.7.0+20261203/elide.python.linux-arm64.txz"
        sha256 "6468485f7c96f627f4409653452af28d53bfe3cafddd53f69d4edd20ab19dd60"
      end
    end
    on_intel do
      url "https://github.com/elide-dev/elide/releases/download/#{version}/elide.linux-amd64.txz"
      sha256 "1a0322cd20b4cc7ab54b101840ed83382af76979658c1edd0bfc87d26cdc5dba"
      resource "python" do
        url "https://github.com/elide-dev/elide/releases/download/1.7.0+20261203/elide.python.linux-amd64.txz"
        sha256 "4d8cd2a99f1f2f097d6d53b91faddaf288e4e92fa8e583e56975159e5258167d"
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
