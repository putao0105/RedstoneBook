import Foundation

// 要求 4：array 成員的型別是 struct 定義的自訂型別，遵從 protocol Identifiable
struct RedstoneComponent: Identifiable {
    let id = UUID()
    let name: String            // 中文名稱
    let englishName: String     // 英文名稱
    let emoji: String           // 圖示
    let category: String        // 分類：電源 / 傳輸 / 邏輯 / 輸出
    let summary: String         // 一句話介紹
    let points: [String]        // 運作重點
    let tip: String             // 小技巧
    let wikiPage: String        // Minecraft Wiki 的頁面名稱

    var wikiURL: URL {
        URL(string: "https://minecraft.wiki/w/\(wikiPage)")!
    }
}

// 導讀頁（水平滑動的分頁）用的資料
struct IntroPage: Identifiable {
    let id = UUID()
    let emoji: String
    let title: String
    let text: String
}

let introPages: [IntroPage] = [
    IntroPage(emoji: "🔴", title: "紅石是什麼？",
              text: "紅石是 Minecraft 裡的「電」。它可以把訊號從一個地方傳到另一個地方，讓門自己打開、燈自己亮起來，甚至做出計算機。"),
    IntroPage(emoji: "⚡️", title: "訊號強度 0～15",
              text: "紅石訊號有強度，最強是 15。訊號每經過一格紅石粉就減弱 1，走 15 格之後就沒電了。"),
    IntroPage(emoji: "🧩", title: "四種角色",
              text: "電源負責產生訊號，傳輸元件負責送訊號，邏輯元件負責判斷，輸出元件負責做事。所有紅石機關都是這四種角色的組合。"),
    IntroPage(emoji: "📖", title: "怎麼讀這本書",
              text: "到「元件圖鑑」分頁點選任何一個元件，就能看到它的原理和小技巧。想看更多，可以直接打開 Minecraft Wiki。")
]

// 要求 4：資料存在 array 裡
let redstoneComponents: [RedstoneComponent] = [
    RedstoneComponent(
        name: "拉桿", englishName: "Lever", emoji: "🎚️", category: "電源",
        summary: "最簡單的開關，扳一下就一直有電，再扳一下就關掉。",
        points: ["輸出最強的訊號強度 15", "狀態會一直保持，直到再被扳動", "會讓它貼著的方塊也被充能"],
        tip: "想做「按一下就一直開著」的機關，用拉桿就對了。",
        wikiPage: "Lever"),
    RedstoneComponent(
        name: "按鈕", englishName: "Button", emoji: "🔘", category: "電源",
        summary: "按下去只會短暫輸出訊號，然後自己彈回來。",
        points: ["石頭按鈕訊號持續約 1 秒", "木頭按鈕訊號持續約 1.5 秒，而且可以被箭射中觸發", "適合拿來做門鈴或一次性的機關"],
        tip: "需要「脈衝」訊號時用按鈕，需要「一直開著」時用拉桿。",
        wikiPage: "Button"),
    RedstoneComponent(
        name: "紅石火把", englishName: "Redstone Torch", emoji: "🕯️", category: "電源",
        summary: "平常一直有電，但它貼著的方塊被充能時，火把就會熄滅。",
        points: ["本身就是一個電源", "可以當作反相器（NOT 閘）使用", "可以把訊號往上方傳"],
        tip: "把火把插在方塊側面、再對方塊送訊號，就做出了 NOT 閘。",
        wikiPage: "Redstone_Torch"),
    RedstoneComponent(
        name: "紅石粉", englishName: "Redstone Dust", emoji: "🔴", category: "傳輸",
        summary: "鋪在地上的「電線」，把訊號送到別的地方。",
        points: ["每經過一格，訊號強度減 1", "最遠可以傳 15 格", "會自動連接旁邊的紅石元件"],
        tip: "線太長沒電了？中間放一個紅石中繼器就能把訊號補回 15。",
        wikiPage: "Redstone_Dust"),
    RedstoneComponent(
        name: "紅石中繼器", englishName: "Redstone Repeater", emoji: "➡️", category: "傳輸",
        summary: "把訊號補滿到 15，還能加上延遲。",
        points: ["訊號只會往一個方向走", "可以調整 1～4 個紅石刻的延遲（0.1～0.4 秒）", "從側面被另一個中繼器充能時會被鎖住"],
        tip: "做連續的延遲電路時，多放幾個中繼器並調延遲就好。",
        wikiPage: "Redstone_Repeater"),
    RedstoneComponent(
        name: "紅石比較器", englishName: "Redstone Comparator", emoji: "🔺", category: "邏輯",
        summary: "比較兩個訊號的強弱，還能讀出箱子裝了多滿。",
        points: ["比較模式：後方訊號大於等於側面才輸出", "減法模式：輸出 後方 − 側面", "可以讀取箱子、漏斗等容器的填滿程度"],
        tip: "把比較器接在箱子後面，就能做出「箱子滿了就亮燈」的倉庫。",
        wikiPage: "Redstone_Comparator"),
    RedstoneComponent(
        name: "偵測器", englishName: "Observer", emoji: "👁️", category: "邏輯",
        summary: "盯著前方的方塊，只要有變化就從後面送出一個短脈衝。",
        points: ["偵測方塊更新，例如作物長大、方塊被放置", "輸出一個非常短的脈衝", "是自動農場最重要的元件"],
        tip: "偵測器的「臉」朝向要偵測的方塊，紅點那一面才是輸出。",
        wikiPage: "Observer"),
    RedstoneComponent(
        name: "活塞", englishName: "Piston", emoji: "🧱", category: "輸出",
        summary: "收到訊號就把前面的方塊推出去。",
        points: ["一次最多推 12 個方塊", "黏性活塞收回時會把方塊拉回來", "黑曜石等方塊推不動"],
        tip: "用兩個黏性活塞就能做出經典的 2×2 隱藏門。",
        wikiPage: "Piston"),
    RedstoneComponent(
        name: "紅石燈", englishName: "Redstone Lamp", emoji: "💡", category: "輸出",
        summary: "有電就亮，沒電就暗，最直覺的輸出元件。",
        points: ["收到任何強度的訊號都會亮", "很適合拿來測試電路有沒有通", "可以拼成顯示器或招牌"],
        tip: "做電路時先接一顆紅石燈當「測試燈」，除錯會快很多。",
        wikiPage: "Redstone_Lamp")
]
