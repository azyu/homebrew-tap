class Bb < Formula
  desc "Bitbucket Cloud CLI inspired by gh"
  homepage "https://github.com/azyu/bb-cli"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/azyu/bb-cli/releases/download/v0.5.0/bb_0.5.0_macos_arm64.tar.gz"
      sha256 "62b073aadb28cb18bae948c9aadd044115f0dd1132fd5bfb9efa48a34f1fc43c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/azyu/bb-cli/releases/download/v0.5.0/bb_0.5.0_linux_amd64.tar.gz"
      sha256 "97af3cc39a2f5c8f0acaf488f0e402d1e9316adac9fa226e89e49d16477aeb41"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/azyu/bb-cli/releases/download/v0.5.0/bb_0.5.0_linux_arm64.tar.gz"
      sha256 "ef0f25598b49e71eb8a7cc2e3d83640408a3a320124bc13f71cd0d3cade91b36"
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
