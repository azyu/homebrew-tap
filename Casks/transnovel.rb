cask "transnovel" do
  version "0.1.7"
  sha256 "b8c59670ae99542c09bc43bd47e013c0f4f246ca802fc9d831be7320cadc0363"

  url "https://github.com/azyu/transnovel/releases/download/v#{version}/TransNovel_#{version}_aarch64.dmg"
  name "TransNovel"
  desc "AI-powered Japanese web novel translator"
  homepage "https://github.com/azyu/transnovel"

  auto_updates true
  depends_on arch: :arm64

  app "TransNovel.app"
end
