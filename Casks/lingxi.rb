cask "lingxi" do
  version "2.0.3"
  sha256 "8fe11aea57d7575e0c0b231e5ad814a2073c8382221654781b34555c5a517cd9"
  url "https://github.com/adowls/homebrew-tap/releases/download/lingxi-v#{version}/lingxi-desktop-#{version}-arm64.dmg"
  name "WPS 灵犀专业版"
  desc "AI office assistant"
  homepage "https://www.lingxi.cn/"

  livecheck do
    skip "Managed by custom sync workflow"
  end
  app "WPS 灵犀.app"
end
