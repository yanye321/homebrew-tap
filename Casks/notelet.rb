cask "notelet" do
  version "0.9.5"
  sha256 "a78f29fc1d74c26fcc8f9cb97f20f2cb9264efa5a7b580954a87241955cb5555"

  url "https://github.com/yanye321/notelet/releases/download/v#{version}-macos/Notelet-#{version}-macos-arm64.dmg"
  name "Notelet"
  desc "Multi-tab scratchpad for snippets, configs and AI chat output"
  homepage "https://github.com/yanye321/notelet"

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "Notelet.app"

  # 应用是 ad-hoc 签名、未公证：去掉隔离标记，避免首次打开被 Gatekeeper 拦下。
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Notelet.app"]
  end

  zap trash: [
    "~/Library/Application Support/Notelet",
    "~/Library/Application Support/io.github.yanye321.notelet",
  ]
end
