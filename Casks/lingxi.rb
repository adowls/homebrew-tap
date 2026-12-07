cask "lingxi" do
  version "1.3.59"
  sha256 "5e806dcdc4e2f5fccef0131c6658eb92f7ca13becf8f633531621c2dfe9d06a1"
  url "https://github.com/adowls/homebrew-tap/releases/download/lingxi-v#{version}/lingxi-desktop-#{version}-arm64.dmg"
  name "WPS 灵犀专业版"
  desc "AI office assistant"
  homepage "https://www.lingxi.cn/"

  livecheck do
    skip "Managed by custom sync workflow"
  end
  app "WPS 灵犀.app"
end
