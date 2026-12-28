class Bb < Formula
  desc "Bitbucket Cloud CLI inspired by gh"
  homepage "https://github.com/azyu/bb-cli"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/azyu/bb-cli/releases/download/v0.7.0/bb_0.7.0_macos_arm64.tar.gz"
      sha256 "4e9281391b4cf6b62ac11488c795c3fff63cbb0c49b5bcfef7fc051ea42876f9"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/azyu/bb-cli/releases/download/v0.7.0/bb_0.7.0_linux_amd64.tar.gz"
      sha256 "5076098c956b2437b25606942b1e4332116fa2db120d53aeb335d3052eea555a"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/azyu/bb-cli/releases/download/v0.7.0/bb_0.7.0_linux_arm64.tar.gz"
      sha256 "706cd6d9a79b8ee6fa15b301ae1594f000af7f0ca818d62aa2cb5e78226082ca"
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
