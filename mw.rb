class Mw < Formula
  desc "The mittwald command-line tool"
  homepage "https://github.com/mittwald/cli"
  url "https://mittwald-cli.s3.eu-central-1.amazonaws.com/versions/1.31.0/9a9a12a/mw-v1.31.0-9a9a12a-darwin-x64.tar.xz"
  sha256 "fe9fdda5e849031fca12f52018e6c9652784663f8fe0a81f52926cc27a283c77"
  version "1.31.0"
  version_scheme 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://mittwald-cli.s3.eu-central-1.amazonaws.com/versions/1.31.0/9a9a12a/mw-v1.31.0-9a9a12a-darwin-arm64.tar.xz"
      sha256 "b04fd3126c78317ef3352be6a30bfeb87e4345ffa55efd4d7988af5842a38a25"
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