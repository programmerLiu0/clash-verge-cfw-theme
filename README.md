# Clash Verge · CFW 简约主题

为喜欢 Clash for Windows 简洁操作方式的用户制作的 Clash Verge Rev 浅色主题。打开软件先看设置，第二项就是代理。切换全局和规则模式时，常用操作都在右侧。

[下载主题包](https://github.com/programmerLiu0/clash-verge-cfw-theme/releases/latest/download/VergeStyle-Windows.zip) · [仅查看 CSS](Verge.css) · [安装脚本源码](Install.ps1)

<p align="center">
  <a href="settings.png"><img src="settings.png" width="680" alt="Clash Verge Rev 2.6.0 实机截图，左侧为导航，右侧为常用设置"></a>
</p>

<details>
<summary>查看代理页实机截图 · 双列节点与右侧工具栏</summary>

全局、规则和直连模式可在顶部切换。截图中的节点名已替换为示例名，节点数量和分组取决于你的配置。

![规则模式下的节点选择和右侧工具栏](proxy.png)

</details>

## 选择安装方式

以 **Windows 上的 Clash Verge Rev 2.6.0** 为适配基准。其他版本可能需要调整 CSS 选择器。此项目独立维护，与 Clash for Windows 和 Clash Verge Rev 官方无隶属关系。

| 想要的效果 | 安装方式 |
| --- | --- |
| 只改变页面样式，保留原有菜单和图标 | 手动粘贴 CSS |
| 同时应用蓝色主题、双列节点、导航顺序、首页卡片和粉紫色 TUN 托盘图标 | 完整安装 |

### 完整安装

1. 从 [Clash Verge Rev 官方仓库](https://github.com/clash-verge-rev/clash-verge-rev/releases) 安装客户端，至少启动一次。
2. 下载上方 ZIP，**完整解压**。通过系统托盘右键退出 Clash Verge，关闭窗口可能仍会驻留。退出期间代理会暂时中断。
3. 查看 `Install.ps1`，确认后右键选择「使用 PowerShell 运行」。Windows 11 可能需要先选「显示更多选项」。无需管理员权限。若脚本受系统策略限制，请用下方手动方式。
4. 启动客户端。导航顺序应为「设置 → 代理 → 订阅 → 首页 → 连接 → 规则 → 日志 → 测试」。首页保留流量图和内核信息。

脚本仅适用于默认配置目录。它从 `Style.json` 和 `Verge.css` 读取界面选项，更新 `verge.yaml` 中对应的顶层字段，并安装 `Pink.ico`。脚本不联网，不导入订阅，不修改节点、端口或分流规则。粉紫图标仅在 TUN 模式下使用，可能与普通模式图标相同。

### 手动安装

1. 先复制保存已有的自定义 CSS。用文本编辑器打开 `Verge.css`，复制全文。
2. 打开「设置 → 主题设置」，将内容粘贴到自定义 CSS 区域，保存并切换到浅色模式。推荐主色 `#007AFF`。
3. 可选：在「界面设置」中启用单色导航图标、流量图和内核占用，取消收起导航栏。在「TUN 模式托盘图标」中选择 `Pink.ico`。将启动页面设为「设置」，代理布局选两列。

### 恢复原样

手动安装时，清空或恢复原 CSS 并撤销手动调整的选项即可。完整安装时按以下步骤恢复。

1. 从托盘退出客户端。按 Win + R，输入 `%APPDATA%\io.github.clash-verge-rev.clash-verge-rev`。
2. 另存当前 `verge.yaml`，从对应的 `StyleBackup-时间戳` 目录复制安装前的 `verge.yaml` 回原处。完整恢复会同时回退安装之后更改的客户端偏好。
3. 将 `icons` 下本次新增的 `tun-时间戳.ico` 移出，把备份目录里的旧 TUN 图标放回 `icons`，重新启动。

## 常见问题

- **没有节点？** 请导入自己的配置。主题只改变界面，无法提供代理服务。
- **升级后布局错位？** 暂时清空自定义 CSS，检查版本兼容性。反馈时请提供客户端版本和脱敏截图。
- **如何改颜色？** 修改 CSS 中的颜色和 `Style.json` 内的 `primary_color`，再重新安装。安装会替换原主题。

不要上传个人 YAML、备份文件夹、订阅链接、节点凭据或未经脱敏的日志。

## 许可和致谢

采用 [GPL-3.0](LICENSE)。感谢 [Clash Verge Rev](https://github.com/clash-verge-rev/clash-verge-rev)。托盘图标及 CSS 内嵌图形分别来自上游 v2.6.0 的 [tray-icon.ico](https://github.com/clash-verge-rev/clash-verge-rev/blob/v2.6.0/src-tauri/icons/tray-icon.ico) 和 [32x32.png](https://github.com/clash-verge-rev/clash-verge-rev/blob/v2.6.0/src-tauri/icons/32x32.png)，权利归原作者。Clash for Windows 仅作为交互风格参考。
