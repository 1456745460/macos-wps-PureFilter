#!/bin/zsh
# 把净化版装到 /Applications/wpsoffice.app
# 会先退出 WPS，并把 /Applications 里现有的 app 挪到 ~/wps-clean-backup/ 下留底
set -e

HERE="${0:A:h}"
BUILT="${1:-$HERE/build/wpsoffice.app}"
TARGET="/Applications/wpsoffice.app"
BACKUP_DIR="$HOME/wps-clean-backup"

if [[ ! -d "$BUILT" ]]; then
  echo "找不到净化版：$BUILT"
  echo "先运行 ./build.sh"
  exit 1
fi

# 退出正在运行的 WPS
osascript -e 'quit app "wpsoffice"' 2>/dev/null || true
sleep 2
pkill -f "wpsoffice.app/Contents/MacOS/wpsoffice" 2>/dev/null || true
sleep 1

if [[ -d "$TARGET" ]]; then
  mkdir -p "$BACKUP_DIR"
  ASIDE="$BACKUP_DIR/wpsoffice-before-replace-$(date +%Y%m%d-%H%M%S).app"
  mv "$TARGET" "$ASIDE"
  echo "原来的 app 已挪到：$ASIDE"
fi

cp -cR "$BUILT" "$TARGET" 2>/dev/null || cp -R "$BUILT" "$TARGET"

# 刷新 LaunchServices 记录
/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "$TARGET" 2>/dev/null || true

echo "已安装：$TARGET"
echo "直接打开 WPS 即可。要还原原版运行 ./restore.sh"
