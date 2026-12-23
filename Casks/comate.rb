cask "comate" do
  version "1.8.37"
  sha256 "ca6b6f359176c7bc00d5404fe3483bca93cbf1614c750659f0244ddae89fe594"
  url "https://github.com/adowls/homebrew-tap/releases/download/comate-v#{version}/WPS.Comate_#{version}_aarch64.dmg"
  name "WPS Comate"
  desc "AI office assistant"
  homepage "https://comate.wps.cn/"

  livecheck do
    skip "Managed by custom sync workflow"
  end
  app "WPS Comate.app"
end
