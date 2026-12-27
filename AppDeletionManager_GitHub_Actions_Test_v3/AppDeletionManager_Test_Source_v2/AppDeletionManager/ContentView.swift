import SwiftUI
import FamilyControls
import ManagedSettings

struct ContentView: View {
    @State private var authorizationStatus = AuthorizationCenter.shared.authorizationStatus
    @State private var removalDenied: Bool? = nil
    @State private var message = "请先授权屏幕使用时间控制。"
    @State private var isWorking = false

    private let store = ManagedSettingsStore()

    private var isAuthorized: Bool {
        authorizationStatus == .approved
    }

    var body: some View {
        VStack(spacing: 20) {
            Spacer(minLength: 24)

            Image(systemName: "shield.lefthalf.filled")
                .font(.system(size: 48, weight: .semibold))
                .foregroundStyle(.blue)

            Text("App 删除管家")
                .font(.largeTitle.bold())

            Text("只管理 iPhone 的 App 删除权限")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            VStack(spacing: 8) {
                Text("当前状态")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text(statusTitle)
                    .font(.title2.bold())
                    .foregroundStyle(statusColor)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 22)
            .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 18))

            if !isAuthorized {
                Button {
                    Task { await requestAuthorization() }
                } label: {
                    Label("授权屏幕使用时间控制", systemImage: "lock.shield")
                        .frame(maxWidth: .infinity)
                        .padding()
                }
                .buttonStyle(.borderedProminent)
                .disabled(isWorking)
            } else {
                Button {
                    setRemovalAllowed(false)
                } label: {
                    Label("禁止删除 App", systemImage: "lock.fill")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                }
                .tint(.green)
                .buttonStyle(.borderedProminent)
                .disabled(isWorking)

                Button {
                    setRemovalAllowed(true)
                } label: {
                    Label("允许删除 App", systemImage: "lock.open")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                }
                .tint(.blue)
                .buttonStyle(.borderedProminent)
                .disabled(isWorking)
            }

            Text(message)
                .font(.footnote)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 8)

            Spacer()
            Text("权限由 Apple Screen Time API 管理")
                .font(.caption2)
                .foregroundStyle(.tertiary)
        }
        .padding(24)
        .onAppear(perform: refreshState)
    }

    private var statusTitle: String {
        guard isAuthorized else { return "尚未授权" }
        guard let removalDenied else { return "状态读取中" }
        return removalDenied ? "禁止删除" : "允许删除"
    }

    private var statusColor: Color {
        guard isAuthorized, let removalDenied else { return .secondary }
        return removalDenied ? .green : .blue
    }

    @MainActor
    private func requestAuthorization() async {
        isWorking = true
        defer { isWorking = false }

        do {
            try await AuthorizationCenter.shared.requestAuthorization(for: .individual)
            authorizationStatus = AuthorizationCenter.shared.authorizationStatus
            refreshState()
            message = isAuthorized
                ? "授权成功。现在可以切换删除权限。"
                : "授权尚未完成，请检查系统提示。"
        } catch {
            authorizationStatus = AuthorizationCenter.shared.authorizationStatus
            message = "授权失败：\(error.localizedDescription)"
        }
    }

    private func setRemovalAllowed(_ allowed: Bool) {
        guard isAuthorized else {
            message = "请先完成屏幕使用时间授权。"
            return
        }

        // denyAppRemoval = true means app removal is blocked.
        store.application.denyAppRemoval = !allowed
        removalDenied = !allowed
        message = allowed
            ? "已设置为允许删除 App。"
            : "已设置为禁止删除 App。"
    }

    private func refreshState() {
        authorizationStatus = AuthorizationCenter.shared.authorizationStatus
        if isAuthorized {
            removalDenied = store.application.denyAppRemoval ?? false
        } else {
            removalDenied = nil
        }
    }
}
