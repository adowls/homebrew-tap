cask "double-commander" do
  arch arm: "aarch64"

  version "1.2.13"
  sha256 arm:   "47eb3a7d510c575017bfbac64d34b6296fee9a7f203d558b3c5a75ca33885648"

  url "https://github.com/doublecmd/doublecmd/releases/download/v#{version}/doublecmd-#{version}.cocoa.#{arch}.dmg"
  name "Double Commander"
  desc "File manager with two panels"
  homepage "https://doublecmd.sourceforge.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos
  depends_on arch: :arm64

  app "Double Commander.app"

  zap trash: [
    "~/.config/doublecmd",
    "~/Library/Caches/doublecmd",
    "~/Library/Preferences/com.company.doublecmd.plist",
    "~/Library/Saved Application State/com.company.doublecmd.savedState",
  ]
end
