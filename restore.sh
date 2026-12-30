#!/bin/zsh
# 把 /Applications/wpsoffice.app 还原成原版备份
set -e

ORIG="${1:-$HOME/wps-clean-backup/wpsoffice-orig.app}"
TARGET="/Applications/wpsoffice.app"

if [[ ! -d "$ORIG" ]]; then
  echo "找不到原版备份：$ORIG"
  exit 1
fi

osascript -e 'quit app "wpsoffice"' 2>/dev/null || true
sleep 2
pkill -f "wpsoffice.app/Contents/MacOS/wpsoffice" 2>/dev/null || true
sleep 1

rm -rf "$TARGET"
cp -cR "$ORIG" "$TARGET" 2>/dev/null || cp -R "$ORIG" "$TARGET"
/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "$TARGET" 2>/dev/null || true
echo "已还原原版：$TARGET"
