cask "muse" do
  version "18.2"
  sha256 "f280426faaf59d4d4c95b4b59575e0876a899753468ba82cf3d48de8a4425483"
  url "https://github.com/adowls/homebrew-tap/releases/download/muse-v#{version}/Muse-#{version}.dmg"
  name "Muse"
  desc "Muse — Your Personal AI Agent"
  homepage "https://ai.meta.com/"

  livecheck do
    skip "Managed by custom sync workflow"
  end
  app "Muse.app"

  zap trash: [
    "/tmp/muse.mac",
    "~/Library/Application Support/com.meta.endo",
    "~/Library/Caches/com.meta.endo",
    "~/Library/HTTPStorages/com.meta.endo",
    "~/Library/Preferences/com.meta.endo.plist",
    "~/Library/Saved Application State/com.meta.endo.savedState",
    "~/Library/WebKit/com.meta.endo",
  ]
end
