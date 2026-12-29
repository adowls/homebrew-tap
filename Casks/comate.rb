cask "comate" do
  version "1.8.41"
  sha256 "88c406ccdff4adc8f3724d68c6121c406f60bb6d77b6906c59b26b98ffe4f2e0"
  url "https://github.com/adowls/homebrew-tap/releases/download/comate-v#{version}/WPS.Comate_#{version}_aarch64.dmg"
  name "WPS Comate"
  desc "AI office assistant"
  homepage "https://comate.wps.cn/"

  livecheck do
    skip "Managed by custom sync workflow"
  end
  app "WPS Comate.app"
end
