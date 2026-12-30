import SwiftUI
import WebKit

// 要求 7：顯示網頁，使用 WebView
struct WebPageView: View {
    let title: String
    let url: URL

    var body: some View {
        WebView(url: url)
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
    }
}

// Tab 裡的 Wiki 頁面
struct WikiView: View {
    var body: some View {
        NavigationStack {
            WebPageView(title: "Minecraft Wiki",
                        url: URL(string: "https://minecraft.wiki/w/Redstone_circuits")!)
        }
    }
}

#Preview {
    WikiView()
}
