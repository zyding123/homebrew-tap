# zyding123 Homebrew Tap

Homebrew tap for macOS apps by [zyding123](https://github.com/zyding123).

## AllowAnywhere

一键解锁 macOS「任何来源」（Allow applications from Anywhere）的原生小工具，带 3 步系统设置引导、应用内检查更新与项目主页按钮。

```bash
brew tap zyding123/tap
brew install --cask allowanywhere
# 若 Homebrew 提示 untrusted tap（Homebrew 7 起）：先执行 brew trust zyding123/tap，再重试安装
```

或一条命令：

```bash
brew install --cask zyding123/tap/allowanywhere
```

- 项目主页：https://github.com/zyding123/allow-anywhere
- 用 Homebrew 安装时，安装包通过命令行下载，通常不会带上隔离属性，首次打开一般不需要「仍要打开」。
- 应用内置更新检查（v0.1.2+）；也可以 `brew upgrade --cask allowanywhere` 更新到 tap 里的最新版本。
- 卸载：`brew uninstall --cask allowanywhere`（加 `--zap` 同时清理偏好与缓存）。
