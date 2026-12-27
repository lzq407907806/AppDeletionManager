App 删除管家 — 测试源码工程

目标功能
- 禁止删除 App
- 允许删除 App

技术实现
- Apple FamilyControls：请求个人设备的屏幕使用时间授权。
- ManagedSettings：通过 application.denyAppRemoval 切换是否允许删除 App。

重要说明
1. 本 ZIP 是 Xcode 源码工程，不是 IPA，也不是已签名安装包。
2. 本工程尚未在 Xcode 编译，也未在 iPhone 真机验证。
3. App 必须带有 com.apple.developer.family-controls entitlement，才能请求 Family Controls 授权。
4. 苹果官方文档说明，开发阶段需通过 Apple Developer Program 使用 Family Controls capability；提交分发还需要申请 Family Controls distribution entitlement。
5. 普通 Apple ID 的 Personal Team 可创建 7 天有效的测试签名，但“7 天签名”本身不代表自动获得 Family Controls entitlement。
6. 因此，只有普通 Apple ID 时，可能无法完成这个 App 的有效签名/运行。若 Xcode 报 entitlement 或 provisioning profile 错误，不是你操作错了，而是苹果账号权限限制。

Windows 用户下一步
1. Windows 不能运行 Xcode；编译 iOS App 需要 macOS + Xcode。
2. 需要借用 Mac 或使用云端 Mac 来打开本工程。
3. 在 Xcode 的 Signing & Capabilities 中登录 Apple ID，选择 Team。
4. 添加 Family Controls capability，并确认 Xcode 能为 App ID / provisioning profile 配置该 entitlement。
5. 如果出现 “Personal Team does not support the Family Controls capability” 或类似错误，先停止，不要付费购买任何服务；把完整报错截图发回来，再判断是否有可行方案。
6. 只有签名成功并安装到 iPhone 后，才能测试两个按钮的实际效果。

工程设置
- iOS Deployment Target：16.0
- Bundle Identifier：com.example.AppDeletionManager（签名之前需改成唯一值）
- 设备：iPhone
- 语言：Swift / SwiftUI

功能逻辑
- 禁止删除：store.application.denyAppRemoval = true
- 允许删除：store.application.denyAppRemoval = false

本工具不绕过苹果系统权限，不使用 MDM，也不要求抹机或监督设备。
