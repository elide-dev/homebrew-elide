class Elide < Formula
  desc "Fast runtime, compiler and toolchain for JVM, JavaScript and Python"
  homepage "https://elide.dev"
  version "1.7.0+20261225"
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
      sha256 "5fa0f2e09e0bf78a7035f79f4e95e331c4fee59ec17207dfaff49b46244a6a46"
      resource "python" do
        url "https://github.com/elide-dev/elide/releases/download/1.7.0+20261225/elide.python.macos-arm64.txz"
        sha256 "b41dd10e1001595eaf307482d84184155bf09f1ff27c9d57fc09b8ebf383c2bb"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elide-dev/elide/releases/download/#{version}/elide.linux-arm64.txz"
      sha256 "3c72c954b8335323f8f6e541b2715f3f7c3869afade2b09c4dab41152bbefc32"
      resource "python" do
        url "https://github.com/elide-dev/elide/releases/download/1.7.0+20261225/elide.python.linux-arm64.txz"
        sha256 "5634467f5db8ab631732ec93a9dd658c2544be7d7a4db8c58154456b1fbf65a9"
      end
    end
    on_intel do
      url "https://github.com/elide-dev/elide/releases/download/#{version}/elide.linux-amd64.txz"
      sha256 "1cb7876ab5a404aba34260d8ada4697d5a264e387991fdca56295b75da43f59b"
      resource "python" do
        url "https://github.com/elide-dev/elide/releases/download/1.7.0+20261225/elide.python.linux-amd64.txz"
        sha256 "742ad8fc8c18a069b03e44c2bfdd5d36c14101a49cca0659d4c21d365745c336"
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
