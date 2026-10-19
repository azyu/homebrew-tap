class Kis < Formula
  desc "KIS Open API CLI for Korea Investment & Securities"
  homepage "https://github.com/azyu/kis-cli"
  version "0.1.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/azyu/kis-cli/releases/download/v0.1.3/kis_0.1.3_macos_arm64.tar.gz"
      sha256 "e41e481e99aa7fcd3bc3c62934bacc5c676c1859ce72ecea72ec6e1c77a7f885"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/azyu/kis-cli/releases/download/v0.1.3/kis_0.1.3_linux_amd64.tar.gz"
      sha256 "d93ff28151c8f2396c6f2fced8d78965925906ac8947404eabbbbe3ecf3abd4e"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/azyu/kis-cli/releases/download/v0.1.3/kis_0.1.3_linux_arm64.tar.gz"
      sha256 "31fda1c07f41a9c8dad9fdb8b12dc855e62d7fd7e11ac92ace452450c17716e4"
    end
  end

  def install
    bin.install "kis"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/kis --help")
  end
end
