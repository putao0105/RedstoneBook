import SwiftUI

// 要求 1：多頁面 App，每個頁面都定義在自己的檔案
// 要求 2：使用 TabView & Tab 製作點選 tab 切換的分頁
struct MainTabView: View {
    var body: some View {
        TabView {
            Tab("導讀", systemImage: "book.pages") {
                IntroPagesView()
            }
            Tab("元件圖鑑", systemImage: "list.bullet.rectangle") {
                ComponentListView()
            }
            Tab("Wiki", systemImage: "globe") {
                WikiView()
            }
        }
        .tint(.red)
    }
}

#Preview {
    MainTabView()
}
