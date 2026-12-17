# NinebotDash · 夜行列车

**NIGHTLINE G 4.1.0**　九号 5 英寸投屏主题，848 × 480。六档角色随换挡切换，光效跟随纵向 G 值变化。英文仪表支持简化路线导航，速度和功率满刻度为 85 km/h 和 6000 W。

[安装方法](#安装方法) · [离线安装包](https://raw.githubusercontent.com/alery315/ninebot-dash-themes/main/packages/nightline_g_vivid-v4.1.0.ndtheme) · [六档全览](examples/nightline_g_vivid/Lineup.jpg) · [32 秒模拟视频](examples/nightline_g_vivid/Nightline-G.mp4) · [制作新主题](docs/guide.md)

## NIGHTLINE G

4.1 调整了纵向 G 光效。估算值的绝对值超过 0.01 G 后开始增强，0.15 G 达到满强度。峰值保持 300 毫秒后渐弱，停车或断开车辆连接时清零。G 数字沿用原来的计算方式。下方配图和视频来自 4.0。

六张图来自同一套主题的模拟骑行，点击可查看原图。

<table>
  <tr>
    <th width="50%" align="center">A · Kafka　玫红</th>
    <th width="50%" align="center">E · Hearthlorn　冰蓝</th>
  </tr>
  <tr>
    <td width="50%"><a href="themes/nightline_g_vivid/preview.jpg"><img src="themes/nightline_g_vivid/preview.jpg" alt="A 档 Kafka · 玫红仪表预览" width="100%"></a></td>
    <td width="50%"><a href="examples/nightline_g_vivid/gear-e.jpg"><img src="examples/nightline_g_vivid/gear-e.jpg" alt="E 档 Hearthlorn · 冰蓝仪表预览" width="100%"></a></td>
  </tr>
  <tr>
    <th width="50%" align="center">D · Xuan Quan　翠绿</th>
    <th width="50%" align="center">S · Firefly　青蓝</th>
  </tr>
  <tr>
    <td width="50%"><a href="examples/nightline_g_vivid/gear-d.jpg"><img src="examples/nightline_g_vivid/gear-d.jpg" alt="D 档 Xuan Quan · 翠绿仪表预览" width="100%"></a></td>
    <td width="50%"><a href="examples/nightline_g_vivid/gear-s.jpg"><img src="examples/nightline_g_vivid/gear-s.jpg" alt="S 档 Firefly · 青蓝仪表预览" width="100%"></a></td>
  </tr>
  <tr>
    <th width="50%" align="center">X1 · Berta III　紫罗兰</th>
    <th width="50%" align="center">X2 · Obsidian　绯红</th>
  </tr>
  <tr>
    <td width="50%"><a href="examples/nightline_g_vivid/gear-x1.jpg"><img src="examples/nightline_g_vivid/gear-x1.jpg" alt="X1 档 Berta III · 紫罗兰仪表预览" width="100%"></a></td>
    <td width="50%"><a href="examples/nightline_g_vivid/gear-x2.jpg"><img src="examples/nightline_g_vivid/gear-x2.jpg" alt="X2 档 Obsidian · 绯红仪表预览" width="100%"></a></td>
  </tr>
</table>

实际可用档位取决于车辆，档位未知时显示 Kafka。速度和功率刻度只影响画面比例。纵向 G 是估算值，负功率触发薄荷色回收光。`AIR` 表示室外气温，`BMS` 表示当前电池数据来源。系统顶栏和右上浮窗由原车叠加。

[导航状态](examples/nightline_g_vivid/navigation.jpg) · [未连接车辆](examples/nightline_g_vivid/no-ble.jpg) · [Swift 绘制代码](themes/nightline_g_vivid/NightlineTheme.swift)

## 安装方法

在 NinebotDash 打开 **主题 → 主题市场 / 导入 → Git 导入**。复制下面这一行到「Git 仓库地址或直链」，先留空子目录，点击「拉取并安装主题」。

```text
https://github.com/alery315/ninebot-dash-themes
```

当前合集只有一套主题，NinebotDash 1.7.1 会直接拉取 NIGHTLINE G。以后添加其他主题后，同一地址会列出各主题目录。需要指定这一套时，子目录填 `themes/nightline_g_vivid`。

网络不稳时，可下载 [NIGHTLINE G 4.1.0 离线包](https://raw.githubusercontent.com/alery315/ninebot-dash-themes/main/packages/nightline_g_vivid-v4.1.0.ndtheme)，从 App 的本地文件入口导入。GitHub 的 **Download ZIP** 包含源码、工具和视频，超出单主题容量限制。本地包和 Git 版可能在主题页各显示一份。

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
