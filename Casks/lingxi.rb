cask "lingxi" do
  version "1.3.65"
  sha256 "5354bf3c4e8ce05f8bfdc241bdb1d76c7514dcce595748a825670979857e57a2"
  url "https://github.com/adowls/homebrew-tap/releases/download/lingxi-v#{version}/lingxi-desktop-#{version}-arm64.dmg"
  name "WPS 灵犀专业版"
  desc "AI office assistant"
  homepage "https://www.lingxi.cn/"

  livecheck do
    skip "Managed by custom sync workflow"
  end
  app "WPS 灵犀.app"
end
