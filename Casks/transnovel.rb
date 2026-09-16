cask "transnovel" do
  version "0.1.6"
  sha256 "9292a6004e57250851d97b656787cf38ce6815c93d408f5e008e61e0ca4b381e"

  url "https://github.com/azyu/transnovel/releases/download/v#{version}/TransNovel_#{version}_aarch64.dmg"
  name "TransNovel"
  desc "AI-powered Japanese web novel translator"
  homepage "https://github.com/azyu/transnovel"

  auto_updates true
  depends_on arch: :arm64

  app "TransNovel.app"
end
