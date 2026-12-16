# NinebotDash · 夜行列车

九号 5 英寸仪表投屏主题合集，画布 848 × 480。使用 NinebotDash 1.7.1 制作，以手机投屏运行，无需刷写车辆固件。

[安装方法](#安装方法) · [制作新主题](docs/guide.md) · [六档全览](examples/nightline_g_vivid/Lineup.jpg) · [32 秒模拟视频](examples/nightline_g_vivid/Nightline-G.mp4)

![NIGHTLINE G 的 A 档，左侧为速度、功率与纵向 G，右侧为电量与胎压](themes/nightline_g_vivid/preview.jpg)

## 安装方法

在 NinebotDash 打开 **主题 → 主题市场 / 导入 → Git 导入**。复制下面这一行到「Git 仓库地址或直链」，先留空子目录，点击「拉取并安装主题」。

```text
https://github.com/alery315/ninebot-dash-themes
```

出现列表后，点一个目录即可安装并切换。想装第二套就再次导入，已装的主题可在主题页切换。也可以把表中完整的目录名填到「多主题合集子目录」直接拉取。

| 子目录 | 版本与区别 | 离线备用 |
| --- | --- | --- |
| [`themes/nightline_g_vivid`](themes/nightline_g_vivid) | **4.0.0 · NIGHTLINE G**　英文仪表，六档角色，纵向 G 与光效联动，简化路线导航 | [下载 .ndtheme](https://raw.githubusercontent.com/alery315/ninebot-dash-themes/main/packages/nightline_g_vivid-v4.0.0.ndtheme) |
| [`themes/nightline_85`](themes/nightline_85) | **3.2.1 · 六色星轨 85**　中文经典版，六档角色，85 km/h、6000 W 满刻度 | [下载 .ndtheme](https://raw.githubusercontent.com/alery315/ninebot-dash-themes/main/packages/nightline_85-v3.2.1.ndtheme) |
| [`themes/kafka_nocturne`](themes/kafka_nocturne) | **2.0.0 · 卡芙卡夜行列车**　中文单角色版，换挡改变光色，列车随速度移动 | [下载 .ndtheme](https://raw.githubusercontent.com/alery315/ninebot-dash-themes/main/packages/kafka_nocturne-v2.0.0.ndtheme) |

网络不稳时，下载所需的单个 `.ndtheme`，从 App 的本地文件入口导入。GitHub 的 **Download ZIP** 会包含所有版本、工具和演示文件，整仓 ZIP 超出单主题容量限制。此前用本地包安装的同款主题，可能与 Git 版各显示一份。

| [六色星轨 85](themes/nightline_85) | [卡芙卡夜行列车](themes/kafka_nocturne) |
| --- | --- |
| ![六色星轨 85 预览](themes/nightline_85/preview.jpg) | ![卡芙卡单角色预览](themes/kafka_nocturne/preview.jpg) |

## NIGHTLINE G

| A | E | D | S | X1 | X2 |
| --- | --- | --- | --- | --- | --- |
| Kafka | Hearthlorn | Xuan Quan | Firefly | Berta III | Obsidian |
| 玫红 | 冰蓝 | 翠绿 | 青蓝 | 紫罗兰 | 绯红 |

实际可用档位取决于车辆，档位未知时显示 Kafka。速度和功率刻度只影响画面比例。纵向 G 是估算值，负功率触发薄荷色回收光。`AIR` 表示室外气温，`BMS` 表示当前电池数据来源。系统顶栏和右上浮窗由原车叠加。

[导航状态](examples/nightline_g_vivid/navigation.jpg) · [未连接车辆](examples/nightline_g_vivid/no-ble.jpg) · [Swift 绘制代码](themes/nightline_g_vivid/NightlineTheme.swift)

## 增加一套主题

在仓库根目录执行第一行，修改生成的素材、Swift 和预览图后，执行后两行。打包会更新 [合集索引](ninebot-themes.json)，不会自动推送。

```bash
python3 tools/theme.py new lunar_ride "LUNAR RIDE"
python3 tools/theme.py pack lunar_ride
python3 tools/theme.py check
```

[制作手册](docs/guide.md) 包含人物帧与眼睛对齐、仪表避让、模拟渲染、版本更新和回退步骤。

## 来源

非官方同人作品。角色与原画相关权利归《崩坏：星穹铁道》及相应权利人所有。演示使用模拟数据，未覆盖全部实车状态。主题保留清单中的 `UNLICENSED` 标识。

上游项目为 Fancy（zyfzsi）的 [NinebotDash v1.7.1](https://github.com/zyfzsi/NinebotDash/tree/v1.7.1)。[打包工具](vendor/ninebotdash/theme_pkg.py) 按上游原样保留，随附 [LICENSE](vendor/ninebotdash/LICENSE) 和 [NOTICE](vendor/ninebotdash/NOTICE)。
