# NinebotDash · 5 英寸投屏主题合集

三套主题适配 848 × 480 仪表，采用英文读数。速度和功率满刻度为 100 km/h 和 10,000 W，超出满刻度时保留实际数字。刻度不改变车辆设置。

[安装方法](#安装方法) · [制作新主题](docs/guide.md)

| 主题 | Git 导入子目录 | 离线安装包 |
| --- | --- | --- |
| [NIGHTLINE G](#nightline-g) · 四位角色 | `themes/nightline_g_vivid` | [5.0.0](https://raw.githubusercontent.com/alery315/ninebot-dash-themes/main/packages/nightline_g_vivid-v5.0.0.ndtheme) |
| [EDGE STRIKE](#edge-strike) · 四档机甲 | `themes/edge_strike` | [1.3.0](https://raw.githubusercontent.com/alery315/ninebot-dash-themes/main/packages/edge_strike-v1.3.0.ndtheme) |
| [NIGHTLINE CRIMSON](#nightline-crimson) · 战斗版 | `themes/nightline_crimson` | [2.0.2](https://raw.githubusercontent.com/alery315/ninebot-dash-themes/main/packages/nightline_crimson-v2.0.2.ndtheme) |

## NIGHTLINE CRIMSON

**2.0.2 · UNLEASHED** 沿用 `nightline_crimson` 的安装 ID。换挡时仪表随角色切换，车速和功率使用车辆上报的实时数据。原车浮窗与巡航提示区域保留给系统。四档在停车和匀速时也会眨眼，发丝与光效独立计时。

| 档位 | 角色 | 布局与动效 |
| --- | --- | --- |
| A / D | Kafka | 丝线牵引车速，蝶翼和光点随风摆动，蛛网宝石显示电量 |
| E | Xuan Quan | 青龙环绕车速，龙鳞按功率点亮，龙珠显示电量 |
| S | Firefly | 红色驾驶舱，装甲推进光与双能量槽。1500 W 点火，4000 W 进入 OVERDRIVE |
| X1 / X2 | Acheron | 斜向车速和刀锋刻度，日蚀显示电量，回收时流光反向 |

![四档模拟骑行](examples/nightline_crimson/Lineup.jpg)

[2.0.0 旧版换挡演示（E、D 调换前）](examples/nightline_crimson/Nightline-Crimson.mp4) · [原车浮窗和巡航提示模拟](examples/nightline_crimson/OEM.jpg) · [导航预览](examples/nightline_crimson/navigation.jpg) · [绘制代码](themes/nightline_crimson/CrimsonTheme.swift) · [1.0.0 旧版安装包](https://raw.githubusercontent.com/alery315/ninebot-dash-themes/main/packages/nightline_crimson-v1.0.0.ndtheme)

## EDGE STRIKE

**1.3.0 · REFORGED** 重绘四台机甲，沿用原有主题 ID 和四档布局。眼甲独立计时，停车或匀速时也会眨眼。E 快速双眨，D 双眼同步闭合，S 缓慢收拢，X1 顺着侧脸斜向闭合。纵向 G 与功率继续控制光效强度。

[零功率、零 G 的四档眨眼特写](examples/edge_strike/Blink.mp4) · [旧版 1.1.0 面甲对比](examples/edge_strike/Visors.jpg)

E 档黄蜂撑地起跑，D 档游隼展翼，S 档蚀日与红色速度环联动，X1 档裂晶沿高踢轨迹释放碎片。导航时四档共用左侧转向和车速区。其他档位沿用黄蜂布局，档位标识以车辆上报为准。

![EDGE STRIKE 四档模拟骑行](examples/edge_strike/Lineup.jpg)

[32 秒四档动效视频](examples/edge_strike/EDGE-STRIKE.mp4) · [Swift 绘制代码](themes/edge_strike/EdgeStrikeTheme.swift)

## NIGHTLINE G

**5.0.0** 将 36 张完整动作帧改为 4 张人物底图、8 张眼皮贴图和代码绘制的发丝。安装包从 9.34 MiB 缩至 1.66 MiB，贴图解码占用从 23.8 MiB 降至 5.57 MiB。

| 车辆档位 | 角色 | 配色 |
| --- | --- | --- |
| A / E | [Kafka](examples/nightline_g_vivid/gear-e.jpg) | 玫红 |
| D | [Xuan Quan](examples/nightline_g_vivid/gear-d.jpg) | 翠绿 |
| S | [Firefly](examples/nightline_g_vivid/gear-s.jpg) | 青蓝 |
| X1 / X2 | [Berta III](examples/nightline_g_vivid/gear-x1.jpg) | 紫罗兰 |

![四位角色模拟骑行](examples/nightline_g_vivid/Lineup.jpg)

同组档位共用角色和配色，仪表显示车辆上报的档位。可对照 [A 档](themes/nightline_g_vivid/preview.jpg)、[X2 档](examples/nightline_g_vivid/gear-x2.jpg) 和 [32 秒换挡视频](examples/nightline_g_vivid/Nightline-G.mp4)。

光效在纵向 G 估算值的绝对值超过 0.01 G 后开始增强，0.15 G 达到满强度。峰值保持 300 毫秒后渐弱。眨眼和呼吸独立计时。

实际可用档位取决于车辆，档位未知时显示 Kafka。速度和功率超出满刻度时保留实际数字。刻度不改变车辆设置。纵向 G 是估算值，负功率触发薄荷色回收光。`AIR` 表示室外气温，`BMS` 表示当前电池数据来源。系统顶栏和右上浮窗由原车叠加。

[导航状态](examples/nightline_g_vivid/navigation.jpg) · [未连接车辆](examples/nightline_g_vivid/no-ble.jpg) · [Swift 绘制代码](themes/nightline_g_vivid/NightlineTheme.swift)

## 安装方法

在 NinebotDash 打开 **主题 → 主题市场 / 导入 → Git 导入**。复制下面这一行到「Git 仓库地址或直链」，先留空子目录，点击「拉取并安装主题」。

```text
https://github.com/alery315/ninebot-dash-themes
```

留空子目录可从合集选择主题。只安装机甲时，子目录填 `themes/edge_strike`。战斗版填 `themes/nightline_crimson`，原版夜行列车填 `themes/nightline_g_vivid`。

网络不稳时，可下载页首对应的离线安装包，从 App 的本地文件入口导入。GitHub 的 **Download ZIP** 包含源码、工具和视频，超出单主题容量限制。本地包和 Git 版可能在主题页各显示一份。

## 增加一套主题

在仓库根目录执行第一行，修改生成的素材、Swift 和预览图后，执行后两行。打包会更新 [合集索引](ninebot-themes.json)，不会自动推送。

```bash
python3 tools/theme.py new lunar_ride "LUNAR RIDE"
python3 tools/theme.py pack lunar_ride
python3 tools/theme.py check
```

[制作手册](docs/guide.md) 包含人物帧与眼睛对齐、仪表避让、模拟渲染、版本更新和回退步骤。

## 来源

EDGE STRIKE 使用 AI 辅助生成的原创机甲插画。NIGHTLINE G 和 NIGHTLINE CRIMSON 为非官方同人作品，角色与原画相关权利归《崩坏：星穹铁道》及相应权利人所有。演示使用模拟数据，未覆盖全部实车状态。主题保留清单中的 `UNLICENSED` 标识。

上游项目为 Fancy（zyfzsi）的 [NinebotDash v1.7.1](https://github.com/zyfzsi/NinebotDash/tree/v1.7.1)。[打包工具](vendor/ninebotdash/theme_pkg.py) 按上游原样保留，随附 [LICENSE](vendor/ninebotdash/LICENSE) 和 [NOTICE](vendor/ninebotdash/NOTICE)。
