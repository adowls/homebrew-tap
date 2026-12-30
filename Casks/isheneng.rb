cask "isheneng" do
  # 深圳能源集团定制版企业微信（企业微信私有化部署客户端，Bundle ID: com.tencent.sec）
  version "3.5.0.3722"
  sha256 "6fad942cec60f7ec2e40ba284d76a06f28aad093fa55db44f8a88c5e8a642bf1"

  # 直链来自官网下载接口 https://isnapp.sec.com.cn/api/dlc/client/download_addrs（MAC / Apple芯片版）
  url "https://dldir1.qq.com/wework/weworklocalapp/c2BNfmoNswiMUMWoKiU9BIfDHW3Spm4CV81iRA7ZiuU/weworklocal_#{version}_Apple_Local.dmg"
  name "i深能"
  desc "Shenzhen Energy Group customized WeCom (enterprise WeChat) client"
  homepage "https://isnapp.sec.com.cn/p"

  # 版本号从官网下载接口的 JSON 中解析：取 Apple 芯片版 dmg 的文件名（排除 Intel 版）
  livecheck do
    url "https://isnapp.sec.com.cn/api/dlc/client/download_addrs"
    regex(/weworklocal_(\d+(?:\.\d+)+)_Apple_Local\.dmg/i)
  end

  # 应用内置 Sparkle，会自行检查并更新
  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "i深能.app"

  # 应用为沙盒运行，数据存放在容器目录
  zap trash: [
    "~/Library/Containers/com.tencent.sec",
    "~/Library/Group Containers/88L2Q4487U.com.tencent.sec",
  ]
end
