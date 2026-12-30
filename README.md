# #5 多頁面電子書 App｜Minecraft 紅石入門 🔴

> GitHub：https://github.com/putao0105/RedstoneBook

## 開發動機
我很喜歡玩 Minecraft，也自己開過伺服器。很多朋友覺得紅石很難，其實只要先認識幾個基本元件就能入門。所以我把紅石元件整理成一本電子書，讓新手可以一頁一頁慢慢看。

## 功能
- **開頭畫面**：發光的紅石 logo，之後淡出進入主畫面
- **導讀**：左右滑動的分頁，介紹紅石是什麼、訊號強度、四種角色
- **元件圖鑑**：依照「電源／傳輸／邏輯／輸出」分類的表格，點進去看每個元件的原理和小技巧
- **Wiki**：直接在 App 裡打開 Minecraft Wiki

## 作業要求對照
| 要求 | 做法 |
|---|---|
| 1. 多頁面 App，新增檔案定義頁面 | `Views/` 資料夾：SplashView、MainTabView、IntroPagesView、ComponentListView、ComponentDetailView、WebPageView |
| 2. TabView & Tab 點選切換分頁 | `MainTabView` 用 `Tab("導讀", systemImage:)` 等三個 Tab |
| 3. NavigationStack & NavigationLink 傳資料，navigation bar 顯示標題 | 表格點選後把 `component` 傳到 `ComponentDetailView`，`.navigationTitle(component.name)`；再從詳細頁把 `wikiURL` 傳到網頁頁 |
| 4. 資料存在 array，型別是 struct 且遵從 Identifiable | `struct RedstoneComponent: Identifiable`，`let redstoneComponents: [RedstoneComponent]` |
| 5. List 製作表格 | `ComponentListView` 用 `List` + `Section` 分類 |
| 6. page 水平滑動分頁 | `IntroPagesView` 用 `.tabViewStyle(.page)` |
| 7. 顯示網頁，使用 WebView | `import WebKit`，`WebView(url:)` |
| 8. 設定開頭畫面 | Info 的 Launch Screen（背景色 + 圖片）＋ SwiftUI 的 `SplashView` 動畫 |
| 9. iPhone & iPad 截圖 | 見下方截圖 |

## 重點程式
```swift
NavigationLink {
    ComponentDetailView(component: component)   // 把資料傳到下一頁
} label: {
    ComponentRow(component: component)
}
```
```swift
TabView {
    ForEach(introPages) { page in IntroCard(page: page) }
}
.tabViewStyle(.page)
.indexViewStyle(.page(backgroundDisplayMode: .always))
```

## 截圖

### iPhone

<img src="medium/iphone-1-splash.png" width="220"> <img src="medium/iphone-2-intro.png" width="220"> <img src="medium/iphone-3-intro-swipe.png" width="220"> <img src="medium/iphone-4-list.png" width="220"> <img src="medium/iphone-5-detail.png" width="220"> <img src="medium/iphone-6-wiki.png" width="220">

### iPad

<img src="medium/ipad-1-splash.png" width="320"> <img src="medium/ipad-2-intro.png" width="320"> <img src="medium/ipad-3-list.png" width="320"> <img src="medium/ipad-4-detail.png" width="320"> <img src="medium/ipad-5-wiki.png" width="320">

## 參考資料
- Minecraft Wiki（minecraft.wiki）
