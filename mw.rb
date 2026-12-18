class Mw < Formula
  desc "The mittwald command-line tool"
  homepage "https://github.com/mittwald/cli"
  url "https://mittwald-cli.s3.eu-central-1.amazonaws.com/versions/1.31.4/79fc34d/mw-v1.31.4-79fc34d-darwin-x64.tar.xz"
  sha256 "8e3b4e6af5fd25b6eb56ca83ea4abaf084da7923c9f3053fd423426c50c20038"
  version "1.31.4"
  version_scheme 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://mittwald-cli.s3.eu-central-1.amazonaws.com/versions/1.31.4/79fc34d/mw-v1.31.4-79fc34d-darwin-arm64.tar.xz"
      sha256 "716d3fae753d223368cd10f8abcc6bdfc3d023baee3638aec8ee2b1088be2b9d"
    end
  end

  def install
    inreplace "bin/mw", /^CLIENT_HOME=/, "export MW_OCLIF_CLIENT_HOME=#{lib/"client"}\nCLIENT_HOME="
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/mw"
  end

  test do
    system bin/"mw", "--version"
  end
end