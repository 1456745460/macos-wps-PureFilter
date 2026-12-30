#!/bin/zsh
# 从原版 WPS 生成净化版（只删组件，不改任何二进制、不重新签名）
#
# 用法：
#   ./build.sh                          # 默认用 ~/wps-clean-backup/wpsoffice-orig.app 生成到 ./build/wpsoffice.app
#   ./build.sh /path/to/原版.app         # 指定原版
#   ./build.sh 原版.app 输出.app         # 都指定
set -e

HERE="${0:A:h}"
SRC="${1:-$HOME/wps-clean-backup/wpsoffice-orig.app}"
OUT="${2:-$HERE/build/wpsoffice.app}"
LIST="$HERE/wps-delete.txt"

if [[ ! -d "$SRC" ]]; then
  echo "找不到原版 app：$SRC"
  echo "把原版 WPS 放到这个路径，或用参数指定，例如：./build.sh /Applications/wpsoffice.app"
  exit 1
fi

echo "原版：$SRC"
echo "输出：$OUT"

rm -rf "$OUT"
mkdir -p "$OUT:h"
# APFS 克隆（很快、不占额外空间）；失败则退回普通复制
cp -cR "$SRC" "$OUT" 2>/dev/null || cp -R "$SRC" "$OUT"

R="$OUT/Contents/Resources/office6/addons"
F="$OUT/Contents/Frameworks/office6/addons"
S="$OUT/Contents/SharedSupport"

while IFS= read -r n; do
  [[ -z "$n" || "$n" == \#* ]] && continue
  rm -rf "$R/$n" "$F/$n"
done < "$LIST"

# 升级器 / 云服务后台程序
rm -rf "$S/WPS Office UpdateTool.app" "$S/wpscloudsvr.app" "$S/yunboxtool.app"

echo "完成："
echo "  Resources addons  $(ls "$R" | wc -l | tr -d ' ') 个"
echo "  Frameworks addons $(ls "$F" | wc -l | tr -d ' ') 个"
echo "下一步：./install.sh  把它装到 /Applications"
