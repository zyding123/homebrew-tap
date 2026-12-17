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
- Homebrew 7 仍会给下载的 App 加上 `com.apple.quarantine` 隔离属性（实测）。当前是 ad-hoc 签名、**未公证**，首次打开仍需 **右键 → 打开**，或先执行 `xattr -dr com.apple.quarantine /Applications/AllowAnywhere.app`。
- 应用内置更新检查（v0.1.2+）；也可以 `brew upgrade --cask allowanywhere` 更新到 tap 里的最新版本。
- 卸载：`brew uninstall --cask allowanywhere`（加 `--zap` 同时清理偏好与缓存）。

## 守夜 (LidGuard)

让 MacBook 合盖不休眠的菜单栏小工具：自动锁屏、延迟息屏、三重保险、自愈巡检、长按 ⌃⇧L 切换、应用内更新检查。

```bash
brew tap zyding123/tap
brew install --cask shouye
```

或一条命令：

```bash
brew install --cask zyding123/tap/shouye
```

- 项目主页：https://github.com/zyding123/shouye
- 首次开启守夜时会请求一次管理员授权，写入 `/etc/sudoers.d/lidguard-disablesleep`（只允许 `pmset -a disablesleep 0` 和 `1` 两条命令）。
- 卸载：`brew uninstall --cask shouye`（加 `--zap` 同时清理 `~/.lidguard`）；已写入的授权规则需手动 `sudo rm /etc/sudoers.d/lidguard-disablesleep`。
