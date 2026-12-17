class Bb < Formula
  desc "Bitbucket Cloud CLI inspired by gh"
  homepage "https://github.com/azyu/bb-cli"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/azyu/bb-cli/releases/download/v0.6.0/bb_0.6.0_macos_arm64.tar.gz"
      sha256 "3f31d2d66b7ea8e0f2f136d039c51652c8b21500ae24e4bf0eeb69adf3ba11f7"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/azyu/bb-cli/releases/download/v0.6.0/bb_0.6.0_linux_amd64.tar.gz"
      sha256 "9935ad3f0415ba1569f0ab6f1c7f189e22907e5db16428306839e20059b24c09"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/azyu/bb-cli/releases/download/v0.6.0/bb_0.6.0_linux_arm64.tar.gz"
      sha256 "c138d477e15e2e22322d3b862345bf976ff10dc060484a4cedde4902c8071964"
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
