cask "notelet" do
  version "0.9.6"
  sha256 "b92d5e6fc7b24d0eacf7fbc1901f93a50384231be567dca23ea30629f0447ada"

  url "https://github.com/yanye321/notelet/releases/download/v#{version}/Notelet-#{version}-macos-arm64.dmg"
  name "Notelet"
  desc "Multi-tab scratchpad for snippets, configs and AI chat output"
  homepage "https://github.com/yanye321/notelet"

  depends_on arch: :arm64
  depends_on :macos

  app "Notelet.app"

  # 应用是 ad-hoc 签名、未公证：去掉隔离标记，避免首次打开被 Gatekeeper 拦下。
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Notelet.app"],
        writable_paths: ["Notelet.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/Library/Application Support/io.github.yanye321.notelet",
    "~/Library/Application Support/Notelet",
  ]
end
