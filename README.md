# homebrew-tap

[Notelet](https://github.com/yanye321/notelet) 的 Homebrew tap（仅 Apple Silicon）。

```bash
brew install --cask yanye321/tap/notelet
```

应用为 ad-hoc 签名、未公证，cask 安装后会去掉隔离标记，首次打开不会被拦。

Casks/notelet.rb 由 `.github/workflows/update-cask.yml` 每天从 notelet 已发布的 macOS Release 更新。

---

Homebrew tap for [Notelet](https://github.com/yanye321/notelet) (Apple Silicon only). The app is ad-hoc signed and not notarized; the cask removes the quarantine attribute after install.
