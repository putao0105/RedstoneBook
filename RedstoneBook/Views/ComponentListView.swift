import SwiftUI

// 要求 3：NavigationStack & NavigationLink 切換頁面、傳資料到下一頁，navigation bar 顯示標題
// 要求 5：使用 List 製作表格
struct ComponentListView: View {
    let categories = ["電源", "傳輸", "邏輯", "輸出"]

    var body: some View {
        NavigationStack {
            List {
                ForEach(categories, id: \.self) { category in
                    Section(category) {
                        ForEach(redstoneComponents.filter { $0.category == category }) { component in
                            NavigationLink {
                                // 把被點選的元件傳到下一頁
                                ComponentDetailView(component: component)
                            } label: {
                                ComponentRow(component: component)
                            }
                        }
                    }
                }
            }
            .navigationTitle("元件圖鑑")
        }
    }
}

// 表格的一列
struct ComponentRow: View {
    let component: RedstoneComponent

    var body: some View {
        HStack(spacing: 14) {
            Text(component.emoji)
                .font(.system(size: 36))
                .frame(width: 52, height: 52)
                .background(Color.red.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 4) {
                Text(component.name)
                    .font(.headline)
                Text(component.englishName)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ComponentListView()
}
