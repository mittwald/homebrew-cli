class Mw < Formula
  desc "The mittwald command-line tool"
  homepage "https://github.com/mittwald/cli"
  url "https://mittwald-cli.s3.eu-central-1.amazonaws.com/versions/1.31.2/45c6785/mw-v1.31.2-45c6785-darwin-x64.tar.xz"
  sha256 "7ee7fa4bf8af7a6a37de717049fb2e7931f18e4891893619fac22c44c21c3e36"
  version "1.31.2"
  version_scheme 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://mittwald-cli.s3.eu-central-1.amazonaws.com/versions/1.31.2/45c6785/mw-v1.31.2-45c6785-darwin-arm64.tar.xz"
      sha256 "4129789b1791bbd33ccbb9f6801b25190f161cc183f678289ce2f9a0e6fbbe65"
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