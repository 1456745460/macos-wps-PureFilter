# WPS 去广告（macOS）

把 `/Applications/wpsoffice.app` 改成纯净版：去掉广告、推广弹窗、推送、升级提示、WPS 云、会员支付组件，并永久禁用自动更新。
（只删除插件/资源目录，不改二进制、不重新签名。）

## 文件

| 文件 | 说明 |
| --- | --- |
| `分析与改动记录.md` | 完整分析：这些广告/云/会员组件分别是什么、为什么只能删不能重签、删了什么、留下什么、踩过的坑 |
| `wps-delete.txt` | 删除清单（67 个 addon 名，Resources / Frameworks 两处同名目录都会删） |
| `build.sh` | 从原版 app 生成净化版到 `./build/wpsoffice.app` |
| `install.sh` | 退出 WPS，把净化版装到 `/Applications/wpsoffice.app`（旧 app 挪到 `~/wps-clean-backup/` 留底） |
| `restore.sh` | 还原原版（用 `~/wps-clean-backup/wpsoffice-orig.app`） |

原版备份在项目目录外：`~/wps-clean-backup/wpsoffice-orig.app`（2.7 GB，APFS 克隆）。

## 用法

```bash
cd ~/PycharmProjects/wps去广告
./build.sh                 # 生成 build/wpsoffice.app（默认从 ~/wps-clean-backup/wpsoffice-orig.app 克隆）
./install.sh               # 装到 /Applications/wpsoffice.app
./restore.sh               # 不要了，还原原版
```

`build.sh` 也可以指定原版和输出路径：

```bash
./build.sh /path/to/原版.app /path/to/输出.app
```

## 改了什么（简版）

- **更新/升级**：删 `SharedSupport/WPS Office UpdateTool.app`、`kwpsupdateui`、`kwhatsnew`、`kwebwhatsnew` → 不会自动更新，标题栏「立即升级」消失
- **广告/推广/推送**：删 `koperationstrategy`、`koperationdocstrategy`、`kpromotionstrategy`、`kcorppromotipsmgr`、`kprome*`（15 个）、`kappmarket`、`messagepush`、`cloudpushsdk`、`kaipushsdk`、`kmessagecenter*`、`klearningtips`、`ktipsmanager` 等 → 启动横幅、气泡、弹窗、推送没了
- **WPS 云**：删 `SharedSupport/wpscloudsvr.app`、`yunboxtool.app` 以及 `kaicloudsdk`、`kcloud*`、`yunbox`、`yunkitapi`、`qing*`、`officespace`、`kwpscowork`、`knewshare` 等 26 个
- **会员/支付**：删 `kspostpay`、`kusercenter`、`kbillcommon`、`kprivilegeresource`、`kcommonprivilege`、`kprivilegerespack`

细节、证据以及不能删的东西（`PurchaseSDK.framework` 必须留；`skins/*_vip` 必须留）见 `分析与改动记录.md`。

## 已知残留

- 首页的「云文档」侧栏、「云空间 0K/1G 扩容」、「精选推荐」面板还在（服务端配置缓存在沙盒容器里，终端没权限动）
- 编辑器工具栏还有「会员专享」标签
- 首页文件名后的「本地」「分享」小标签显示成黑块（未修，2026-12-30 决定先不管）

[![Powered by Alma](https://alma.now/badge.svg)](https://alma.now)
