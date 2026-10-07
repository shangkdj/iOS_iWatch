import SwiftUI

struct TrendView: View {
    @State private var selectedRange = 0

    var body: some View {
        VStack {
            // 时间范围切换
            Picker("时间范围", selection: $selectedRange) {
                Text("7天").tag(0)
                Text("30天").tag(1)
                Text("90天").tag(2)
            }
            .pickerStyle(.segmented)
            .padding()

            // 图表占位
            Spacer()

            VStack(spacing: 16) {
                Image(systemName: "chart.line.uptrend.xyaxis")
                    .font(.system(size: 60))
                    .foregroundColor(.gray)

                Text("趋势图表")
                    .font(.headline)
                    .foregroundColor(.gray)

                Text("接入数据后显示")
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()
        }
        .navigationTitle("健康趋势")
    }
}

#Preview {
    NavigationStack {
        TrendView()
    }
}
