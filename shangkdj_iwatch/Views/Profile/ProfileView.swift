import SwiftUI

struct ProfileView: View {
    var body: some View {
        List {
            // 用户信息头部
            Section {
                HStack(spacing: 16) {
                    Image(systemName: "person.circle.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.blue)

                    VStack(alignment: .leading, spacing: 4) {
                        Text("韩同学")
                            .font(.title3)
                            .bold()
                        Text("user@example.com")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
                .padding(.vertical, 8)
            }

            // 健康设置
            Section("健康设置") {
                NavigationLink {
                    Text("HRV 阈值设置")
                } label: {
                    Label("HRV 阈值", systemImage: "waveform.path.ecg")
                }

                NavigationLink {
                    Text("步数目标设置")
                } label: {
                    Label("步数目标", systemImage: "figure.walk")
                }

                NavigationLink {
                    Text("单位制设置")
                } label: {
                    Label("单位制", systemImage: "ruler")
                }
            }

            // 通知设置
            Section("通知设置") {
                NavigationLink {
                    Text("推送管理")
                } label: {
                    Label("推送管理", systemImage: "bell.fill")
                }

                NavigationLink {
                    Text("推送时间")
                } label: {
                    Label("推送时间", systemImage: "clock.fill")
                }
            }

            // 天气设置
            Section("天气设置") {
                NavigationLink {
                    Text("天气城市")
                } label: {
                    Label("天气城市", systemImage: "location.fill")
                }
            }

            // 通用
            Section {
                NavigationLink {
                    Text("关于")
                } label: {
                    Label("关于", systemImage: "info.circle")
                }

                NavigationLink {
                    Text("隐私政策")
                } label: {
                    Label("隐私政策", systemImage: "hand.raised.fill")
                }

                Button(role: .destructive) {
                    // 退出登录
                } label: {
                    Label("退出登录", systemImage: "rectangle.portrait.and.arrow.right")
                }
            }
        }
        .navigationTitle("我的")
    }
}

#Preview {
    NavigationStack {
        ProfileView()
    }
}
