class Elide < Formula
  desc "Fast runtime, compiler and toolchain for JVM, JavaScript and Python"
  homepage "https://elide.dev"
  version "1.7.0+20261213"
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
      sha256 "748cf68bcd7a9348e748dbbc6a21249f471cce0b248a1aba5f54eee4f444ca00"
      resource "python" do
        url "https://github.com/elide-dev/elide/releases/download/1.7.0+20261213/elide.python.macos-arm64.txz"
        sha256 "c65092c5398f4fbaf0aef7e6fd4ec3b4a538d1b1f553daf1221e5aa75b6eadb1"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elide-dev/elide/releases/download/#{version}/elide.linux-arm64.txz"
      sha256 "9dc2ce9b72e4a4b7e3f71176e6a571020c44703e374371115abe2a51cd23010b"
      resource "python" do
        url "https://github.com/elide-dev/elide/releases/download/1.7.0+20261213/elide.python.linux-arm64.txz"
        sha256 "761d95455b0820994937a09c902e4d779f8042a8c9f625649c1548fb5996c634"
      end
    end
    on_intel do
      url "https://github.com/elide-dev/elide/releases/download/#{version}/elide.linux-amd64.txz"
      sha256 "36d47ba85c073234453a4d50b32089dfa4967f3d079980ba6c552ff9e4d47ead"
      resource "python" do
        url "https://github.com/elide-dev/elide/releases/download/1.7.0+20261213/elide.python.linux-amd64.txz"
        sha256 "327f8db54b80ec9a2999b4fa4a37f787c957a8f54846fa82143a29f2c2da908e"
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
