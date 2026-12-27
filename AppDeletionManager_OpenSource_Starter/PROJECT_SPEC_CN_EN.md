# 产品需求 / Product brief

## 中文
产品：AppDeletionManager（应用删除管理）

界面只保留两个主要按钮：
- 禁止删除 App
- 允许删除 App

必须显示真实授权和执行结果，不能只改变界面文字。

不做：应用锁、广告、统计、订阅、MDM、设备监督、抹机、越狱；不收集数据，不要求 Apple ID 密码。

开发者必须验证：
1. 当前 iOS 是否支持个人用户 individual Family Controls 授权。
2. Family Controls entitlement 的申请、签名和安装要求。
3. `ManagedSettingsStore.application.denyAppRemoval` 在目标 iOS 版本和授权模式下是否有效。
4. 普通免费 Apple ID 的实际限制；不得假定 7 天签名就足够。
5. 在真实 iPhone 上完成授权和两个按钮的完整测试。

## English
A minimal iPhone app with only two actions: Prevent App Deletion and Allow App Deletion. It must report actual authorization and system behavior, not merely update UI text.

Out of scope: app locker features, ads, analytics, subscriptions, MDM, supervised-device enrollment, erase, jailbreak, data collection, or requesting Apple ID credentials.

Contributors must verify individual Family Controls authorization, entitlement/signing/install requirements, `denyAppRemoval` behavior on supported real devices, free-account limitations, and the complete physical-device workflow.
