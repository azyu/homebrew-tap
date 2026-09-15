class Bb < Formula
  desc "Bitbucket Cloud CLI inspired by gh"
  homepage "https://github.com/azyu/bb-cli"
  version "0.2.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/azyu/bb-cli/releases/download/v0.2.9/bb_0.2.9_macos_arm64.tar.gz"
      sha256 "51181c513a46bd61b4d58ac9a2e8c8237f9fc9ef58c5317465dbb9bb413a6556"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/azyu/bb-cli/releases/download/v0.2.9/bb_0.2.9_linux_amd64.tar.gz"
      sha256 "a045755ea131659391f065509d815bbe24ded6a6773b20ee92147d29876175c5"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/azyu/bb-cli/releases/download/v0.2.9/bb_0.2.9_linux_arm64.tar.gz"
      sha256 "c8aebde287dbe5271d09706983e8d7ade0931b057963ea3613637a7bec7e5b8a"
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
