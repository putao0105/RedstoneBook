import SwiftUI

// 要求 6：利用 page 實現水平滑動的分頁
struct IntroPagesView: View {
    var body: some View {
        NavigationStack {
            TabView {
                ForEach(introPages) { page in
                    IntroCard(page: page)
                        .padding(.bottom, 48)   // 留空間給下方的頁碼點點
                }
            }
            .tabViewStyle(.page)
            .indexViewStyle(.page(backgroundDisplayMode: .always))
            .background(
                LinearGradient(colors: [.red.opacity(0.25), .clear],
                               startPoint: .top, endPoint: .bottom)
            )
            .navigationTitle("紅石入門")
        }
    }
}

struct IntroCard: View {
    let page: IntroPage

    var body: some View {
        VStack(spacing: 20) {
            Text(page.emoji)
                .font(.system(size: 90))
            Text(page.title)
                .font(.title.bold())
            Text(page.text)
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
        }
        .padding(28)
        .frame(maxWidth: 500)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 28))
        .padding(24)
    }
}

#Preview {
    IntroPagesView()
}
