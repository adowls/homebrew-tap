cask "comate" do
  version "1.8.30"
  sha256 "dff9d019eb504fa0f362167dc4cd646842081238584462ba1e378675d6d0ac5a"
  url "https://github.com/adowls/homebrew-tap/releases/download/comate-v#{version}/WPS.Comate_#{version}_aarch64.dmg"
  name "WPS Comate"
  desc "AI office assistant"
  homepage "https://comate.wps.cn/"

  livecheck do
    skip "Managed by custom sync workflow"
  end
  app "WPS Comate.app"
end
