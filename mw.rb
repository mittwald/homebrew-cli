class Mw < Formula
  desc "The mittwald command-line tool"
  homepage "https://github.com/mittwald/cli"
  url "https://mittwald-cli.s3.eu-central-1.amazonaws.com/versions/1.32.0/613919e/mw-v1.32.0-613919e-darwin-x64.tar.xz"
  sha256 "4bba74ca12a358db8f35a93ad1b312c0ba5b32bf34228f8cd3b5faa501cce39b"
  version "1.32.0"
  version_scheme 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://mittwald-cli.s3.eu-central-1.amazonaws.com/versions/1.32.0/613919e/mw-v1.32.0-613919e-darwin-arm64.tar.xz"
      sha256 "de5763d8360f556b56b6c05882cd7ff6e0202bbd5983c9f1383796a2784719f0"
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