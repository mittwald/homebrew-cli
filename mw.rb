class Mw < Formula
  desc "The mittwald command-line tool"
  homepage "https://github.com/mittwald/cli"
  url "https://mittwald-cli.s3.eu-central-1.amazonaws.com/versions/1.31.1/637de35/mw-v1.31.1-637de35-darwin-x64.tar.xz"
  sha256 "8ef688367eefc4fabb14dc26d60cbeb76408ea83c54b30c9aef6a184b123dca8"
  version "1.31.1"
  version_scheme 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://mittwald-cli.s3.eu-central-1.amazonaws.com/versions/1.31.1/637de35/mw-v1.31.1-637de35-darwin-arm64.tar.xz"
      sha256 "eb1d7e2074d2421cc8efb0f7a7cacd77a231777f8a17c09154126b657323cf89"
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