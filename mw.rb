class Mw < Formula
  desc "The mittwald command-line tool"
  homepage "https://github.com/mittwald/cli"
  url "https://mittwald-cli.s3.eu-central-1.amazonaws.com/versions/1.31.3/2c0da7d/mw-v1.31.3-2c0da7d-darwin-x64.tar.xz"
  sha256 "9a579b724634eca83580526ea0c655752d08e677bf14165fb07922cdb27c5fd3"
  version "1.31.3"
  version_scheme 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://mittwald-cli.s3.eu-central-1.amazonaws.com/versions/1.31.3/2c0da7d/mw-v1.31.3-2c0da7d-darwin-arm64.tar.xz"
      sha256 "367542b6d65bafe42bf938297617b57e35671a1bf971bbc3dc1cec6a9b8a18a8"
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