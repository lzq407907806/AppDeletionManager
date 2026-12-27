# AppDeletionManager

**A tiny iPhone utility concept: two controls for app deletion.**  
**一个极简 iPhone 工具：用两个按钮控制是否允许删除 App。**

> Status / 状态：早期原型与协作需求征集。This is NOT a complete, verified, installable Xcode project. 本仓库目前不是完整、验证通过、可安装的 Xcode 工程。

## Goal / 目标
- **Prevent App Deletion / 禁止删除 App**
- **Allow App Deletion / 允许删除 App**

Intended frameworks: Apple's `FamilyControls` and `ManagedSettings`, including `denyAppRemoval`, only where supported and properly authorized. 计划使用苹果 `FamilyControls`、`ManagedSettings` 及 `denyAppRemoval`，但必须以系统支持和苹果授权为前提。

## Important platform limitations / 重要限制
- APIs are subject to iOS version, entitlement, authorization, signing and distribution requirements.
- A free Apple ID / Personal Team does NOT guarantee the required Family Controls entitlement.
- A simulator build does not prove that the feature works on a real iPhone.
- Do not assume a 7-day free signature is sufficient.
- Desired solution must not require MDM, supervised-device enrollment, device erase or jailbreak.

相关 API 受 iOS 版本、entitlement、授权、签名和分发要求限制。普通免费 Apple ID 不保证拥有 Family Controls 权限。模拟器编译成功不代表真机可用。不能假定 7 天免费签名足够。目标方案不接受 MDM、设备监督、抹机或越狱。

## Help wanted / 寻求开发者帮助
1. Verify current requirements for individual Family Controls authorization on a personal iPhone.
2. Verify entitlement, signing and installation requirements.
3. Create a complete, reproducible Xcode project.
4. Test both controls on a physical iPhone and report actual system behavior.
5. Explain realistic personal-testing options without a paid developer membership, if any.

欢迎开发者核实个人设备授权要求、补齐完整 Xcode 工程、验证真机效果，并说明免费个人测试的真实限制。

## Privacy / 隐私
No analytics, personal data collection or network access are intended. Never commit Apple ID passwords, certificates, provisioning profiles or secrets. 本项目不应收集数据或联网；严禁提交账号密码、证书、描述文件和密钥。

## License / 许可证
MIT. See [LICENSE](LICENSE).
