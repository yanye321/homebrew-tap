# homebrew-tap

[Notelet](https://github.com/yanye321/notelet) 的 Homebrew tap（仅 Apple Silicon）。

```bash
brew tap yanye321/tap
brew trust yanye321/tap   # 新版 Homebrew 要先信任第三方 tap
brew install --cask notelet
```

应用为 ad-hoc 签名、未公证，cask 安装后会去掉隔离标记，首次打开不会被拦。

Casks/notelet.rb 由 `.github/workflows/update-cask.yml` 每天从 notelet 已发布的 Release（带 macOS dmg） 更新。

---

Homebrew tap for [Notelet](https://github.com/yanye321/notelet) (Apple Silicon only). The app is ad-hoc signed and not notarized; the cask removes the quarantine attribute after install.
