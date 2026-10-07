import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            // Tab 1: 首页
            NavigationStack {
                DashboardView()
            }
            .tabItem {
                Label("首页", systemImage: "house.fill")
            }
            .tag(0)

            // Tab 2: 数据
            NavigationStack {
                TrendView()
            }
            .tabItem {
                Label("数据", systemImage: "chart.bar.fill")
            }
            .tag(1)

            // Tab 3: 手表
            NavigationStack {
                WatchView()
            }
            .tabItem {
                Label("手表", systemImage: "applewatch")
            }
            .tag(2)

            // Tab 4: 我的
            NavigationStack {
                ProfileView()
            }
            .tabItem {
                Label("我的", systemImage: "person.fill")
            }
            .tag(3)
        }
        .accentColor(.blue)
    }
}

#Preview {
    ContentView()
}
