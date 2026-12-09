class Lambdary < Formula
  desc "Local development server for AWS Lambda functions"
  homepage "https://github.com/open-southeners/lambdary"
  license :cannot_represent

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    on_intel do
      url "https://github.com/open-southeners/lambdary/releases/download/1.3.0/lambdary_1.3.0_darwin_amd64.tar.gz"
      sha256 "2dfd37468dab8752005c8379c86654f33ae37ddf317a30e3f1a097558dc7269d"
    end

    on_arm do
      url "https://github.com/open-southeners/lambdary/releases/download/1.3.0/lambdary_1.3.0_darwin_arm64.tar.gz"
      sha256 "1e1790c0d3be794c85b30c177cf05fb50b906d8c909423d826df519ffa4e2ede"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/open-southeners/lambdary/releases/download/1.3.0/lambdary_1.3.0_linux_amd64.tar.gz"
      sha256 "7ee7cd1a822bb9b5c1a387316c848e2c812e222b9df2161876695f478f4a2f83"
    end

    on_arm do
      url "https://github.com/open-southeners/lambdary/releases/download/1.3.0/lambdary_1.3.0_linux_arm64.tar.gz"
      sha256 "577fcaa91e6f50da4b264d0a6581ca20e7ba0baa055608f0b177aa58c64d3cae"
    end
  end

  def install
    bin.install "lambdary"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lambdary --version")
    assert_match "Usage", shell_output("#{bin}/lambdary --help")
  end
end
