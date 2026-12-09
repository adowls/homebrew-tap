cask "lingxi" do
  version "1.3.62"
  sha256 "d941ec748a911d267b251ed0cae42299a5b2370b2a991c174b0b437f2e9165a2"
  url "https://github.com/adowls/homebrew-tap/releases/download/lingxi-v#{version}/lingxi-desktop-#{version}-arm64.dmg"
  name "WPS 灵犀专业版"
  desc "AI office assistant"
  homepage "https://www.lingxi.cn/"

  livecheck do
    skip "Managed by custom sync workflow"
  end
  app "WPS 灵犀.app"
end
