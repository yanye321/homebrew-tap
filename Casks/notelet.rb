cask "notelet" do
  version "0.9.8"
  sha256 "47f8dc71218834b26c6e3eb3778df2628d4c2873134b3c54b5bb7cdf08600012"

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
