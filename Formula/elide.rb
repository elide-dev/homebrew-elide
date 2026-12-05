class Elide < Formula
  desc "Fast runtime, compiler and toolchain for JVM, JavaScript and Python"
  homepage "https://elide.dev"
  version "1.7.0+20261205"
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
      sha256 "ac86ac2d911da32a855ee3a675070021f77164073869af478ecddc9f47e8c1dd"
      resource "python" do
        url "https://github.com/elide-dev/elide/releases/download/1.7.0+20261205/elide.python.macos-arm64.txz"
        sha256 "0758b039d737b05dfcd035fb474cab7c1ef84d0dff2d92f6ca77a709fa0a900f"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elide-dev/elide/releases/download/#{version}/elide.linux-arm64.txz"
      sha256 "0d2cdbc53a33978227d98762b5efff3819b89bf9c48287df4c249fa156d5ddc3"
      resource "python" do
        url "https://github.com/elide-dev/elide/releases/download/1.7.0+20261205/elide.python.linux-arm64.txz"
        sha256 "b4336ff873197012fb533ff3661c566decfed96c42461f93ce081c81a9d91e29"
      end
    end
    on_intel do
      url "https://github.com/elide-dev/elide/releases/download/#{version}/elide.linux-amd64.txz"
      sha256 "73876075257ad16fb9fbc07d5819d1e7c036c2a24009a8051d0502c448adda26"
      resource "python" do
        url "https://github.com/elide-dev/elide/releases/download/1.7.0+20261205/elide.python.linux-amd64.txz"
        sha256 "22c9ee4b9c440ad574b473f33af4f71b421b2521878d1f78fedb4608bbe4cf30"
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
