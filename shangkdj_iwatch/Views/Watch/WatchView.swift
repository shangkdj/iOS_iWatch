import SwiftUI

struct WatchView: View {
    var body: some View {
        List {
            Section("手表状态") {
                HStack {
                    Image(systemName: "applewatch")
                        .foregroundColor(.green)
                    Text("已连接")
                    Spacer()
                    Text("电量 85%")
                        .foregroundColor(.gray)
                }
            }

            Section("同步") {
                HStack {
                    Label("上次同步", systemImage: "arrow.triangle.2.circlepath")
                    Spacer()
                    Text("刚刚")
                        .foregroundColor(.gray)
                }

                Button {
                    // 手动同步
                } label: {
                    Label("立即同步", systemImage: "arrow.clockwise")
                }
            }

            Section("表盘设置") {
                Toggle("显示 HRV", isOn: .constant(true))
                Toggle("显示步数", isOn: .constant(true))
                Toggle("显示心率", isOn: .constant(false))
            }
        }
        .navigationTitle("手表管理")
    }
}

#Preview {
    NavigationStack {
        WatchView()
    }
}
