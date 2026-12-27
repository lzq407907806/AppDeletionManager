import SwiftUI
import FamilyControls
import ManagedSettings

struct ContentView: View {
    @State private var status = "请先申请屏幕使用时间授权"
    private let store = ManagedSettingsStore()

    var body: some View {
        VStack(spacing: 22) {
            Text("应用删除管理").font(.largeTitle.bold())
            Text(status).foregroundStyle(.secondary)
            Button("禁止删除 App") {
                store.application.denyAppRemoval = true
                status = "已提交禁止删除设置"
            }.buttonStyle(.borderedProminent)
            Button("允许删除 App") {
                store.application.denyAppRemoval = false
                status = "已提交允许删除设置"
            }.buttonStyle(.bordered)
            Button("申请屏幕使用时间授权") {
                Task {
                    do {
                        try await AuthorizationCenter.shared.requestAuthorization(for: .individual)
                        status = "授权请求已完成，请在真机验证"
                    } catch {
                        status = "授权失败：\\(error.localizedDescription)"
                    }
                }
            }.font(.footnote)
        }.padding()
    }
}
