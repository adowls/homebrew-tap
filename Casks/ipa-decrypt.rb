cask "ipa-decrypt" do
  version "1.2.3"
  sha256 arm:   "01bf6d612646a0d48d958c715383041c1174df7b4f982688c94e44f4ac1c1f13"

  # 上游 Release tag（含 iOS 版本号）与 macOS 应用版本不一致，
  # 因此使用 GitHub latest 直链，版本号由 dmg 文件名承载
  url "https://github.com/Re13orn/IPA-Decrypt/releases/latest/download/IPA-Decrypt-macOS-#{version}-arm64.dmg"
  name "IPA Decrypt"
  name "IPA 解密"
  desc "Download and decrypt App Store & TestFlight IPAs"
  homepage "https://github.com/Re13orn/IPA-Decrypt/"

  # 从 302 重定向的目标文件名中解析 macOS 应用版本号
  livecheck do
    url :url
    strategy :header_match
    regex(/IPA-Decrypt-macOS[._-]v?(\d+(?:\.\d+)+)[._-]arm64\.dmg/i)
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
