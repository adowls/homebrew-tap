cask "comate" do
  version "1.8.39"
  sha256 "32f0944a3cd187634323fb21402448c2f6a26649fe1df5954a1f0844e3487353"
  url "https://github.com/adowls/homebrew-tap/releases/download/comate-v#{version}/WPS.Comate_#{version}_aarch64.dmg"
  name "WPS Comate"
  desc "AI office assistant"
  homepage "https://comate.wps.cn/"

  livecheck do
    skip "Managed by custom sync workflow"
  end
  app "WPS Comate.app"
end
