cask "comate" do
  version "1.8.20"
  sha256 "b914b922bda23d000b6c3a65ef70f3d48fe9843c6ca37b82605bd9a05a827bd5"
  url "https://github.com/adowls/homebrew-tap/releases/download/comate-v#{version}/WPS.Comate_#{version}_aarch64.dmg"
  name "WPS Comate"
  desc "AI office assistant"
  homepage "https://comate.wps.cn/"

  livecheck do
    skip "Managed by custom sync workflow"
  end
  app "WPS Comate.app"
end
