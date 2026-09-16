class Bb < Formula
  desc "Bitbucket Cloud CLI inspired by gh"
  homepage "https://github.com/azyu/bb-cli"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/azyu/bb-cli/releases/download/v0.3.0/bb_0.3.0_macos_arm64.tar.gz"
      sha256 "0077d2831d7117a612bf08f5749fb644931fd5193ea70e4d355879e9a1eed333"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/azyu/bb-cli/releases/download/v0.3.0/bb_0.3.0_linux_amd64.tar.gz"
      sha256 "22e4bb38c31a0b4a9d15a2ce20d0f4bfebdc3181fefb5259af25a1875d296396"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/azyu/bb-cli/releases/download/v0.3.0/bb_0.3.0_linux_arm64.tar.gz"
      sha256 "2fcb4a13e961fa551cd6b3ba22e93f63cbc737460eb55d22fddaedb0a9d9c801"
    end
  end

  def install
    bin.install "bb"
    generate_completions_from_executable(bin/"bb", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bb version")
  end
end
