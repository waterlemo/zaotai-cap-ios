# zaotai-cap — 灶台菜谱 iOS 外壳（Capacitor 9）

把 https://waterlemo.github.io/zaotai-recipes/ 包成 iOS App。
网站源在 `waterlemo/zaotai-recipes` 的 `docs/`。

- `www/` — 站点文件拷贝（`zaotai-recipes/docs/` 的副本，由 `update-ipa.sh` 刷新）
- `ios/` — Xcode 工程（部署目标 iOS 16 / Swift Package Manager）
- `capacitor.config.json` — appId `com.waterlemo.zaotai`，appName `灶台菜谱`，入口 `index.html`
- `update-ipa.sh` — 拉站点最新代码 → docs→www → cap sync → xcodebuild(无签名) → `build/zaotai-unsigned.ipa`（并复制到 `~/Downloads`）

## 用法

```bash
npm install
./update-ipa.sh
```
把 `build/zaotai-unsigned.ipa` 交给续签工具（SideStore / AltStore）签名安装。

## 备注

- 应用图标：用站点 `icon.svg` 渲染 1024 并铺平底色 `#2e4737`。
- 站点 `index.html` 自带 CSP（`default-src 'self'; connect-src 'self' https:`）——Capacitor 注入的 bridge 不受页面 CSP 限制，云端接口（tencentscf https）在 `connect-src https:` 里，正常。
- App 数据在 WKWebView localStorage（origin `capacitor://localhost`），不与 Safari 共享。
