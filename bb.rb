class Bb < Formula
  desc "Bitbucket Cloud CLI inspired by gh"
  homepage "https://github.com/azyu/bb-cli"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/azyu/bb-cli/releases/download/v0.4.0/bb_0.4.0_macos_arm64.tar.gz"
      sha256 "9f67481b7c6e0d8d078e7f23e52e632aee83accdba9df0f4332e7781ab29c3a8"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/azyu/bb-cli/releases/download/v0.4.0/bb_0.4.0_linux_amd64.tar.gz"
      sha256 "54a0aa89f25f67173ddbff929248c0f9bd1a2f30bdc09dd3ccafb313336ddbd6"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/azyu/bb-cli/releases/download/v0.4.0/bb_0.4.0_linux_arm64.tar.gz"
      sha256 "6045ca2b88638f6c66821d947b3ff12ace9de8340b53a9c7ec40d2439becb3a0"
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
