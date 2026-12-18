# 从一张立绘到可安装的投屏主题

用 `lunar_ride` 演示如何从 [NIGHTLINE G 5.0](../themes/nightline_g_vivid) 分出一套独立主题。所有命令在仓库根目录运行。新主题先在本机试，最后一步才推送到公开仓库。

## 1　选起点

已有本地仓库时进入 `~/IdeaProjects/ninebot-dash-themes`。换电脑时先克隆一次。

```bash
cd ~/IdeaProjects
git clone https://github.com/alery315/ninebot-dash-themes.git
cd ninebot-dash-themes
python3 tools/theme.py check
```

校验和打包只用 Python 3 标准库。写入远端需要自己的 GitHub 推送权限。已配置 SSH 时，克隆也可以用 `git@github.com:alery315/ninebot-dash-themes.git`。

**想要两套并存**，用新的 ID。工具会复制四套角色资源，更新清单、Swift 文件名、入口函数、注释和运行时的 `themeKey`。刚建好的副本仍然使用原画和界面，直到换掉相应内容。

```bash
python3 tools/theme.py new lunar_ride "LUNAR RIDE"
```

**想更新已有主题**，保留目录、ID 和入口，直接修改原文件，在打包前递增 `theme.json` 的 `version`。例如从 `5.0.0` 升到 `5.0.1`。旧包会保留。

**想从空白仪表起步**，用上游脚手架代替复制。以下命令只在没有同名目录时执行。脚手架会生成自己的默认资料，记得按实际屏幕、作者和功能修改。

```bash
python3 vendor/ninebotdash/theme_pkg.py init themes/minimal_arc --id minimal_arc --name "MINIMAL ARC" --author alery315
```

## 2　先安排可读区域

在 848 × 480 画布上先放速度和导航，再安排角色。原点在左上，向右、向下为正。可用 [九号仪表设计规范](https://github.com/zyfzsi/NinebotDash/blob/v1.7.1/docs/DASHBOARD_DESIGN_SPEC.md) 对照。

| 区域 | 这套主题的做法 |
| --- | --- |
| 顶部 44 px | 让出系统顶栏。背景可以铺满，重要文字放在下方 |
| 右上 x 642–844、y 44–260 | 避开原车浮窗。电量弧、续航、电压、气温和胎压放在它下面 |
| 左侧 | 数字时速优先，下面是功率、G 和两行行程统计。导航时给路线和转向信息让位 |
| 中间 | 角色和光环共用视觉中心，轨道从人物后面穿过。前景高光避开眼睛和读数 |
| 右下 | 胎压、胎温在 y 402 前结束，避开 y 404 起的巡航提示 |

| 普通骑行 | 导航中 |
| --- | --- |
| ![普通骑行](../themes/nightline_g_vivid/preview.jpg) | ![导航中](../examples/nightline_g_vivid/navigation.jpg) |

## 3　给四套角色换素材

在 `themes/lunar_ride/LunarRideTheme.swift` 中，`nightPassenger` 把六个档位映射到四个素材编号。编号沿用旧版，保留原文件名即可。未知档位使用 Kafka，仪表仍按车辆数据绘制档位标识。

| 档位 | 编号 | 角色 | 背景、人物与两张眼皮 |
| --- | --- | --- | --- |
| A / E | 0 | Kafka | `sky0`、`body0`、`lid0f1`、`lid0f2` |
| D | 2 | Xuan Quan | `sky2`、`body2`、`lid2f1`、`lid2f2` |
| S | 3 | Firefly | `sky3`、`body3`、`lid3f1`、`lid3f2` |
| X1 / X2 | 4 | Berta III | `sky4`、`body4`、`lid4f1`、`lid4f2` |

1. 使用有权使用的素材。每人导出一张 366 × 389 的透明 PNG 底图，预留会飘动的发丝。绘制中心为 `(476, 250 + pos)`，显示尺寸为 388 × 412。
2. 以人物显示框左上角为原点，截取从 (63, 88) 开始的 204 × 110 区域制作透明眼皮层。f1 半闭，f2 闭合，覆盖原睁眼区域。眼皮跟随底图一起呼吸。
3. 在 `nightHair` 中为新角色调整平移和缩放。用 `hairLock` 定义发根、两个控制点、发梢、宽度和颜色。固定发根，让 `lead` 和 `lag` 驱动不同发梢。Kafka 的后发先画，前发在底图之后画。换人时先去掉旧发丝，再按新轮廓逐束添加。
4. 每人使用一张 344 × 195 背景。同步修改 `nightName`、`ribbonColor` 和 `silk`。共用的 `engraving.png` 是仪表叠层，`express.png` 是列车。
5. 增删文件后同步更新 `theme.json` 的 `assets` 和 Swift 中的 `drawImage`。清单写 `assets/body0.png`，代码用 `body0`。

![四套角色](../examples/nightline_g_vivid/Lineup.jpg)

5.0 的 18 张贴图解码后占 5.57 MiB，上限为 24 MiB。每张约占「宽 × 高 × 4」字节。

## 4　调数据和光效

在 [主绘制函数](../themes/nightline_g_vivid/NightlineTheme.swift#L378) 里搜索下表片段。先试一处，预览结果满意后再改下一处。

| 要调整的内容 | 位置与做法 |
| --- | --- |
| 速度、功率弧线 | `v/100.0`、`dAbs(w)/10000.0` 控制满刻度，原始读数继续显示。这些参数只用于绘图 |
| G 值与亮度 | `intensity*1.24` 改成 `intensity*0.8` 可减弱光效。`starTrails`、`fluxMantle` 分别画星轨和人物边缘光 |
| 估算与回收 | 先用平滑车速的变化判断方向。手机纵向估算同向且差异较小时参与融合。薄荷绿回收取决于负功率，单独减速不一定触发 |
| 行程 | `nightStat` 排列 TRIP、TIME、MAX、AVG。`nightDuration` 负责时长格式 |
| 导航 | `routeEN` 画路线，`enTurn` 映射转向提示。当前英文版没有路名。新设计按实际能力配置 `capabilities` |
| 电池与轮胎 | `ctx.battery`、`s.weather`、`drawTirePressureWidget`。AIR 是室外气温，BMS 是来源标记，F/R 是前后胎。数据缺失时隐藏或显示占位 |
| 无车机速度 | 真实输入缺少车辆 BLE 速度时，Vivid 版隐藏时速数字和 G 光效。可对照 [NO BLE](../examples/nightline_g_vivid/no-ble.jpg) |

## 5　先在 Mac 上看实际绘制效果

打包不依赖 Swift。预览需要 macOS、Swift 6 工具链，导出视频另需 `ffmpeg`。以下命令把上游 1.7.1 固定在本地忽略目录，只需准备一次。如果已经有 `.local/NinebotDash/Package.swift`，可跳过下载。

```bash
mkdir -p .local
git clone --depth 1 --branch v1.7.1 https://github.com/zyfzsi/NinebotDash.git .local/NinebotDash
git -C .local/NinebotDash rev-parse HEAD
```

本次验证的上游提交为 `097a272dff87329dfd3f5669a5c93a4ef527a0ee`。完成准备后执行下列命令。这里的预览都在本机生成，不需要车辆和高德密钥。

```bash
python3 tools/theme.py preview lunar_ride
open build/lunar_ride/states
python3 tools/theme.py preview lunar_ride --movie
open build/lunar_ride/ride.mp4
```

- 第一组从本地安装包渲染静止、巡航、回收、导航等画面。检查左右信息区、三位数时速、低电量、无车机连接、胎压缺失时的布局。
- 第二组用 [模拟脚本](../tools/Simulate.swift) 在 32 秒内依次切换六档，观察眨眼、发梢、换挡过渡和回收光。用 `1.6 / 5.5 / 9.6 / 13.5 / 17.7 / 23.2` 秒定位每一档，约 26.4 秒为 100 km/h、10,000 W 满刻度示例。EDGE STRIKE 每 8 秒换一档。演示不含原车的顶栏和浮窗。
- 用任意满意的一帧更新主题列表封面。例如下列命令会**替换草稿里的预览图**，输出 848 × 480 JPEG。也可以手动放入自己的封面。

```bash
ffmpeg -v error -y -ss 1.6 -i build/lunar_ride/ride.mp4 -frames:v 1 -q:v 2 themes/lunar_ride/preview.jpg
```

如果只想做小改动，直接用下一步的安装包在手机上预览。Mac 渲染通过后，仍需检查手机端是否能编译，再在停车状态检查车机遮挡和实际数据源。

## 6　生成安装包和合集索引

```bash
python3 tools/theme.py pack lunar_ride
python3 tools/theme.py check
```

`pack` 会校验单个主题，把当前版本输出到 `packages/lunar_ride-v1.0.0.ndtheme`，并将新目录追加到仓库根部的 [ninebot-themes.json](../ninebot-themes.json)。`check` 会比对索引中每个目录的源码、图片与对应离线包的解压内容。草稿在第一次打包前不会出现在列表里。

```json
{
  "themes": [
    "themes/nightline_g_vivid",
    "themes/lunar_ride"
  ]
}
```

这是增加示例主题后的结构。列表中写仓库内的相对目录，顺序就是选择器顺序。每个目录独立包含 `theme.json`、入口 Swift、`assets/` 和可选封面，避免放入原图、视频和脚本。清单中的 `entryFile`、`entry` 要和文件名、函数名一致。ID 长 2 到 32 位，以小写英文字母开头，之后可用小写字母、数字和下划线，避开内置 ID。

| 1.7.1 校验项 | 上限 |
| --- | --- |
| 单主题压缩包 / 解压后 | 12 MiB / 25 MiB |
| 每套文件数 / Swift 源码 | 64 / 1.5 MiB |
| 单张图片 | 2 MiB、2048 × 2048 |
| 运行时贴图解码合计 | 24 MiB |

## 7　试装、推送、回退

1. **本地试装**　把单个 `.ndtheme` 发到手机，使用 NinebotDash 本地导入。如果已连接并授权 Android 调试，也可执行 `adb push packages/lunar_ride-v1.0.0.ndtheme /sdcard/Download/`。检查换挡时人名与光效同步，导航结束后能恢复普通布局。
2. **推送前检查**　给首页补一行介绍和新包链接。本仓库公开，仔细核对素材来源、模拟画面和差异。不要提交密钥、手机日志、真实轨迹、未经处理的截图或缺乏分发许可的素材。
3. **推送**　完成试装后，按实际版本和名称替换示例。下列命令按仓库默认分支 `main` 编写。

```bash
python3 tools/theme.py check
git add -- themes/lunar_ride packages/lunar_ride-v1.0.0.ndtheme ninebot-themes.json README.md
git diff --cached --stat
git diff --cached -- ninebot-themes.json themes/lunar_ride/theme.json
git commit -m "Add Lunar Ride 1.0.0"
git push origin main
```

4. **从手机选择**　主题 → 主题市场 / 导入 → Git 导入，输入 `alery315/ninebot-dash-themes`。添加第二套主题后，留空子目录会显示列表，点目录即可导入并切换。也可直接用 `alery315/ninebot-dash-themes#themes/lunar_ride`。只有一套时，1.7.1 会直接尝试该目录。若缓存未更新，可用 `alery315/ninebot-dash-themes@提交的完整SHA#themes/lunar_ride` 固定到某次提交，或下载单个离线包。
5. **退回旧版**　快速回退可用 `packages/` 里保留的旧安装包。本地导入和 Git 导入的安装标识不同。如需把旧设计重新推送到 Git 版，恢复该主题目录的已知可用内容，使用高于当前版的新版本号再打包，保留历史提交。

## 排查

| 现象 | 先看这里 |
| --- | --- |
| 仓库能打开，列表没有新主题 | 检查默认分支的根索引，清空上次填的子目录，确认 `pack` 和 `git push` 都完成了 |
| 本地能装，Git 导入缺素材 | 检查 `assets` 的完整路径和大小写。Git 按清单读取，务必提交每张图片 |
| App 报超限 | 看 `check` 的解码内存和报错路径。确认选的是单主题文件而非 GitHub 整仓 ZIP |
| 同一版本内容不同 | 在 `theme.json` 中提升版本，重新打包，保留旧包 |
| 换人物后眨眼错位 | 检查底图和两张眼皮的锚点、缩放与呼吸偏移是否一致 |
| 仪表 G 值不动 | 确认车辆 BLE 速度可用，速度在变化。停车或匀速时光效会收敛，不能用静态封面判断联动 |

参考 [上游合集规范](https://github.com/zyfzsi/NinebotDash/blob/v1.7.1/docs/HOT_THEME_REPO_SPEC.md) 和 [Android 1.7.1 导入实现](https://github.com/zyfzsi/NinebotDash/blob/v1.7.1/AndroidApp/core/src/main/kotlin/com/zyfzsi/ninebotdash/core/hottheme/ThemeRegistryClient.kt)。这个仓库可以直接导入。NIGHTLINE G 的市场收录进度见 [NinebotDash-Themes 投稿 PR #13](https://github.com/zyfzsi/NinebotDash-Themes/pull/13)。
