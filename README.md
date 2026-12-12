# Processing 互動程式設計 · 2021 春季課堂練習

本倉庫用於學習 Arduino / Processing。目前內容以 Processing `.pde` 素描（sketch）為主，收錄 2021 年課堂練習、貪吃蛇原型，以及幾組網路與鍵盤／滑鼠互動實驗；目前尚未收錄 Arduino `.ino` 程式。

## 從哪裡開始

| 想試的互動 | 在 Processing 開啟 |
| --- | --- |
| 用方向鍵控制貪吃蛇 | [game1.pde](dar/game1/game1.pde) |
| 按一下滑鼠畫線，查看座標 | [group_5.pde](dar/group_5/group_5.pde) |
| 練習英文單字輸入 | [group_8.pde](dar/group_8/group_8.pde) |

**網路實驗提醒**　`dar/group_4/` 的讀取與回放範例仍指向早期課堂伺服器，請先檢查網址。`player1` 會把按鍵和時間寫入本機 `*log.txt`。僅使用測試文字，請勿輸入密碼或個人資料。上傳功能預設關閉。

## 為什麼第二次點擊後，第一條線還在？

在 [group_5.pde](dar/group_5/group_5.pde) 裡，視窗大小為 1024 × 768，`draw()` 每次都從中心 `(512, 384)` 畫到目前的 `(x, y)`。可以先用紙筆預測三個畫面。

1. 尚未點擊時，終點是 `(100, 100)`。左上方另一條短線來自 `setup()` 呼叫的 `draw_up()`。
2. 先後點擊中心右方、正下方，兩次之間等畫面更新。兩條新線和原本的線都會留下。
3. 假設把 `draw()` 開頭的 `background(0)` 取消註解，每一幀只會看到目前那條放射線。原有短線和點擊時寫上的座標也會被清除。

[Processing 的背景繪製說明](https://processing.org/reference/background_)能解釋這個差異。若要讓固定短線始終可見，應該在每次清除畫面之後再呼叫 `draw_up()`。

## 功能亮點

- **貪吃蛇練習**：以方向鍵控制移動，包含穿越視窗邊界、隨機食物、得分與尾巴長度等練習版本。
- **毒物變化版**：`106306015/game1/` 額外加入毒物、扣分與遊戲結束提示。
- **網路互動實驗**：`dar/group_4/` 包含讀取遠端文字、記錄按鍵與時間、POST 上傳，以及讀取紀錄回放時間軸的素描。
- **滑鼠座標實驗**：`dar/group_5/` 以滑鼠點擊顯示座標並畫線，適合觀察座標系。
- **輸入比對實驗**：`dar/group_8/` 隨機顯示英文單字，並即時比對鍵盤輸入。

## 環境需求

1. 安裝 [Processing IDE](https://processing.org/download)。
2. 大部分素描只使用 Processing 內建功能；`dar/group_4/player1/` 額外使用 `import http.requests.*`，需安裝 [HTTP Requests for Processing](https://github.com/runemadsen/http-requests-for-processing)（可從 Processing Contribution Manager 或該專案說明安裝）。
3. `dar/group_4/` 的網路素描依賴 2021 年課堂使用的遠端端點；若端點已停止服務或 DNS 無法解析，需替換成可用的測試端點才能執行完整流程。

## 使用方式

1. 複製或下載本倉庫。
2. 開啟 Processing IDE，選擇 **File → Open...**。
3. 開啟想執行的素描主檔。Processing 素描的主檔名稱需與所在資料夾相同，例如：
   - `dar/game1/game1.pde`
   - `106306015/game1/game1.pde`
   - `dar/group_5/group_5.pde`
   - `dar/group_8/group_8.pde`
4. 按下 Processing IDE 的 **Run** 按鈕執行。
5. 貪吃蛇素描使用方向鍵移動；`dar/group_8/` 使用鍵盤輸入、滑鼠點擊清除目前輸入。

## 專案結構

```text
.
├── 106101097/ ... 108703015/
│   └── game1/             # 20 組以學號格式命名的貪吃蛇課堂練習
├── dar/
│   ├── game1/             # 含食物、分數與尾巴長度的貪吃蛇版本
│   ├── group_4/           # 遠端文字、按鍵紀錄、上傳與回放實驗
│   │   ├── player1/       # 記錄按鍵與時間，可選擇上傳至測試端點
│   │   └── player2/       # 讀取遠端紀錄並依時間軸回放
│   ├── group_5/           # 滑鼠座標與線條實驗
│   └── group_8/           # 隨機單字與鍵盤輸入比對實驗
└── README.md
```

以學號格式命名的 `game1/` 素描多數是同一個基礎練習版本；`106306015/game1/` 是延伸版本，額外包含 `food.pde`、`dashboard.pde` 與毒物機制。

## 常見問題

### 為什麼 `player1` 出現 `http.requests` 相關錯誤？

代表 Processing 找不到 HTTP Requests for Processing 函式庫。請先安裝該函式庫，再重新開啟或執行素描。

### 為什麼 `group_4` 無法取得遠端資料或上傳？

讀取與回放範例依賴早期課堂的遠端服務，可能已無法連線。上傳範例的 [send1.pde](dar/group_4/player1/send1.pde) 將 `uploadEndpoint` 留空，避免自動傳送輸入紀錄。僅在取得同意並確認測試服務由自己管理時，才設定 HTTPS 端點。

### 這個倉庫有自動化測試或建置指令嗎？

沒有。此倉庫是 Processing 素描集合，目前未包含自動化測試、建置腳本或 CI 設定；請以 Processing IDE 開啟各素描並手動執行。

### 為什麼有些檔名叫 `snack.pde`？

這些檔案實際上是貪吃蛇（snake）的移動與控制邏輯，`snack` 是早期作業保留下來的命名。為維持原始課堂作業結構，目前未重新命名。
