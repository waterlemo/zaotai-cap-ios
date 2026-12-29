#!/bin/bash
# 一键重打 ipa（灶台菜谱）
#   ./update-ipa.sh
set -euo pipefail
cd "$(dirname "$0")"

SITE="$HOME/dev/zaotai-recipes"

if [ -d "$SITE/.git" ]; then
  https_proxy="${https_proxy:-http://127.0.0.1:7890}" http_proxy="${http_proxy:-http://127.0.0.1:7890}" \
    git -C "$SITE" -c http.version=HTTP/1.1 pull --ff-only 2>/dev/null || echo "⚠️ git pull 失败，用本地 docs/ 继续"
fi

rm -rf www && mkdir www && cp -R "$SITE/docs/." www/
npx cap sync ios >/dev/null

cd ios/App
xcodebuild -project App.xcodeproj -scheme App -configuration Release -sdk iphoneos \
  -destination 'generic/platform=iOS' -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY="" CODE_SIGN_ENTITLEMENTS="" \
  build 2>&1 | tail -2

cd ../..
rm -rf Payload build && mkdir -p Payload build
cp -R ios/App/build/Build/Products/Release-iphoneos/App.app Payload/
zip -qry build/zaotai-unsigned.ipa Payload
cp build/zaotai-unsigned.ipa "$HOME/Downloads/zaotai-unsigned.ipa"
echo "✅ 完成: $(pwd)/build/zaotai-unsigned.ipa"
ls -la build/zaotai-unsigned.ipa
