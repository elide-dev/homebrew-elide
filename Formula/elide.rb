class Elide < Formula
  desc "Fast runtime, compiler and toolchain for JVM, JavaScript and Python"
  homepage "https://elide.dev"
  version "1.6.4+20261130"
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
      sha256 "e74a87f8aa7531dbb19de1449504145b7a413014e8a2dbdf6bbf4971d37883fb"
      resource "python" do
        url "https://github.com/elide-dev/elide/releases/download/1.6.4+20261130/elide.python.macos-arm64.txz"
        sha256 "9d5e54f2615d556a5b300cf19145cf7ff302d9484d589d684a2837359d5760e1"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elide-dev/elide/releases/download/#{version}/elide.linux-arm64.txz"
      sha256 "9376db63cb7db5a73d4b170c9af424d5beea88aacd818b25674cbd6f848c1009"
      resource "python" do
        url "https://github.com/elide-dev/elide/releases/download/1.6.4+20261130/elide.python.linux-arm64.txz"
        sha256 "d12934cfa96a1d936408430a41455dc976f5dcbed15db77c08725add65b23c6a"
      end
    end
    on_intel do
      url "https://github.com/elide-dev/elide/releases/download/#{version}/elide.linux-amd64.txz"
      sha256 "8ef9319ebd9c30096b88bba2deb6b8f358bb8e884d17fa50681e25c92ffca6df"
      resource "python" do
        url "https://github.com/elide-dev/elide/releases/download/1.6.4+20261130/elide.python.linux-amd64.txz"
        sha256 "0576802884c70122822fe987cd091c531290711fed6f125850078712163ac92b"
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
