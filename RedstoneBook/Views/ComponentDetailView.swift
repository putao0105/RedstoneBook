import SwiftUI

// 第二層頁面：接收上一頁傳來的 component
struct ComponentDetailView: View {
    let component: RedstoneComponent

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // 標頭
                VStack(spacing: 8) {
                    Text(component.emoji)
                        .font(.system(size: 100))
                    Text(component.englishName)
                        .font(.title3)
                        .foregroundStyle(.secondary)
                    Text(component.category)
                        .font(.caption.bold())
                        .padding(.horizontal, 12)
                        .padding(.vertical, 4)
                        .background(Color.red.opacity(0.15), in: Capsule())
                }
                .frame(maxWidth: .infinity)

                Text(component.summary)
                    .font(.title3)

                // 運作重點
                VStack(alignment: .leading, spacing: 10) {
                    Text("運作重點")
                        .font(.headline)
                    ForEach(component.points, id: \.self) { point in
                        Label(point, systemImage: "bolt.fill")
                    }
                }

                // 小技巧
                VStack(alignment: .leading, spacing: 8) {
                    Label("小技巧", systemImage: "lightbulb.fill")
                        .font(.headline)
                        .foregroundStyle(.orange)
                    Text(component.tip)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.orange.opacity(0.12), in: RoundedRectangle(cornerRadius: 16))

                // 再傳資料到第三層：Wiki 網頁
                NavigationLink {
                    WebPageView(title: component.englishName, url: component.wikiURL)
                } label: {
                    Label("在 Minecraft Wiki 查看", systemImage: "safari")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red, in: RoundedRectangle(cornerRadius: 14))
                        .foregroundStyle(.white)
                }
            }
            .padding()
            .frame(maxWidth: 700)
            .frame(maxWidth: .infinity)
        }
        .navigationTitle(component.name)   // navigation bar 上顯示標題
    }
}

#Preview {
    NavigationStack {
        ComponentDetailView(component: redstoneComponents[0])
    }
}
