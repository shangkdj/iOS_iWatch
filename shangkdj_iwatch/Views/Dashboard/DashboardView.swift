import SwiftUI

struct DashboardView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                // 日期头部
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("今日健康")
                            .font(.largeTitle)
                            .bold()
                        Text("2026年10月7日 周三")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    Spacer()
                }
                .padding(.horizontal)

                // HRV 卡片
                MetricCard(
                    icon: "waveform.path.ecg",
                    iconColor: .purple,
                    title: "HRV",
                    value: "48.65",
                    unit: "ms",
                    trend: .up
                )

                // 心率卡片
                MetricCard(
                    icon: "heart.fill",
                    iconColor: .red,
                    title: "心率",
                    value: "75",
                    unit: "bpm",
                    trend: .stable
                )

                // 步数卡片（带进度条）
                StepsCard(
                    steps: 5234,
                    goal: 8000
                )
            }
            .padding(.vertical)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("")
        .navigationBarHidden(true)
    }
}

// MARK: - 通用指标卡片
struct MetricCard: View {
    let icon: String
    let iconColor: Color
    let title: String
    let value: String
    let unit: String
    let trend: TrendType

    var body: some View {
        HStack(spacing: 16) {
            // 图标
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(iconColor)
                .frame(width: 48, height: 48)
                .background(iconColor.opacity(0.15))
                .clipShape(Circle())

            // 标题 + 数值
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                HStack(alignment: .firstTextBaseline, spacing: 4) {
                    Text(value)
                        .font(.title)
                        .bold()
                    Text(unit)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }

            Spacer()

            // 趋势箭头
            TrendBadge(trend: trend)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
        .padding(.horizontal)
    }
}

// MARK: - 步数卡片（带进度条）
struct StepsCard: View {
    let steps: Int
    let goal: Int

    var progress: Double {
        min(Double(steps) / Double(goal), 1.0)
    }

    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 16) {
                Image(systemName: "figure.walk")
                    .font(.title2)
                    .foregroundColor(.green)
                    .frame(width: 48, height: 48)
                    .background(Color.green.opacity(0.15))
                    .clipShape(Circle())

                VStack(alignment: .leading, spacing: 4) {
                    Text("步数")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    HStack(alignment: .firstTextBaseline, spacing: 4) {
                        Text("\(steps)")
                            .font(.title)
                            .bold()
                        Text("步")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }

                Spacer()

                Text("\(Int(progress * 100))%")
                    .font(.headline)
                    .foregroundColor(.green)
            }

            // 进度条
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.green.opacity(0.15))
                        .frame(height: 8)

                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.green)
                        .frame(width: geo.size.width * progress, height: 8)
                }
            }
            .frame(height: 8)

            HStack {
                Text("目标 \(goal) 步")
                    .font(.caption)
                    .foregroundColor(.gray)
                Spacer()
                Text("还差 \(goal - steps) 步")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
        .padding(.horizontal)
    }
}

// MARK: - 趋势类型
enum TrendType {
    case up, down, stable

    var icon: String {
        switch self {
        case .up: return "arrow.up.right"
        case .down: return "arrow.down.right"
        case .stable: return "minus"
        }
    }

    var color: Color {
        switch self {
        case .up: return .green
        case .down: return .red
        case .stable: return .gray
        }
    }
}

// MARK: - 趋势标签
struct TrendBadge: View {
    let trend: TrendType

    var body: some View {
        Image(systemName: trend.icon)
            .font(.caption)
            .foregroundColor(trend.color)
            .padding(6)
            .background(trend.color.opacity(0.15))
            .clipShape(Circle())
    }
}

#Preview {
    NavigationStack {
        DashboardView()
    }
}
