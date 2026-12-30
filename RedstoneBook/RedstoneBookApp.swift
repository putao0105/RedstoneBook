import SwiftUI

@main
struct RedstoneBookApp: App {
    // 要求 8：開頭畫面。App 啟動時先顯示 SplashView，1.8 秒後淡出進入主畫面
    // （另外在 Info 裡也設定了系統的 Launch Screen 顏色和圖片）
    @State private var showSplash = true

    var body: some Scene {
        WindowGroup {
            ZStack {
                MainTabView()

                if showSplash {
                    SplashView()
                        .transition(.opacity)
                        .zIndex(1)
                }
            }
            .task {
                try? await Task.sleep(for: .seconds(1.8))
                withAnimation(.easeOut(duration: 0.5)) {
                    showSplash = false
                }
            }
        }
    }
}
