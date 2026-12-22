cask "omlx" do
  version "0.8.8"
  sha256 "cfe85a3fd7f022ed467a80c406fa28447befdd90d72889a1d761f0ef5e4614de"

  # 上游同时提供 macos15-sequoia 与 macos26-27 两个 DMG；
  # 这里固定使用面向 macOS 26/27 的构建。
  url "https://github.com/jundot/omlx/releases/download/v#{version}/oMLX-#{version}-macos26-27.dmg"
  name "oMLX"
  desc "LLM inference server with continuous batching and SSD caching"
  homepage "https://omlx.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "oMLX.app"

  zap trash: [
    "~/.omlx",
  ]
end
