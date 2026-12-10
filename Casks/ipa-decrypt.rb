cask "ipa-decrypt" do
  version "1.2.4"
  sha256 arm:   "a781777242d9f7b1c47bd13cc67a37de7b9db6fb74bb3d8af1547b0f577613ac"

  # 上游 Release tag（含 iOS 版本号）与 macOS 应用版本不一致，
  # 因此使用 GitHub latest 直链，版本号由 dmg 文件名承载
  url "https://github.com/Re13orn/IPA-Decrypt/releases/latest/download/IPA-Decrypt-macOS-#{version}-arm64.dmg"
  name "IPA Decrypt"
  name "IPA 解密"
  desc "Download and decrypt App Store & TestFlight IPAs"
  homepage "https://github.com/Re13orn/IPA-Decrypt/"

  # 上游 Release tag（含 iOS 版本号）与 macOS 应用版本不一致，
  # 版本号由 dmg 文件名承载，因此从 latest Release 的资产名中解析
  # macOS 应用版本（tag 本身不可用）
  livecheck do
    url :url
    strategy :github_latest do |json, regex|
      json["assets"]&.filter_map { |asset| asset["name"][regex, 1] }
    end
    regex(/^IPA-Decrypt-macOS-(\d+(?:\.\d+)+)-arm64\.dmg$/i)
  end

  depends_on arch: :arm64

  app "IPA 解密.app"

  zap trash: [
    "~/Library/Application Support/IPADecryptMac",
    "~/Library/Caches/local.ipadecrypt.mac",
    "~/Library/Preferences/local.ipadecrypt.mac.plist",
    "~/Library/Preferences/local.ipadecrypt.readmepreview.plist",
    "~/Library/Saved Application State/local.ipadecrypt.mac.savedState",
    "~/Library/HTTPStorages/local.ipadecrypt.mac",
    "~/Library/WebKit/local.ipadecrypt.mac",
  ]
end
