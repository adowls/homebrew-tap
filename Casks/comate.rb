cask "comate" do
  version "1.8.35"
  sha256 "6bc96d8205c691e4c66f75341d1e51a7b9757fc62d80c70dd29ce82bdbcaf3b2"
  url "https://github.com/adowls/homebrew-tap/releases/download/comate-v#{version}/WPS.Comate_#{version}_aarch64.dmg"
  name "WPS Comate"
  desc "AI office assistant"
  homepage "https://comate.wps.cn/"

  livecheck do
    skip "Managed by custom sync workflow"
  end
  app "WPS Comate.app"
end
