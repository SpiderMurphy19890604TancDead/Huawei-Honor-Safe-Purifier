**[简体中文](README.md)** | **[繁體中文](README_TW.md)** | **[English](README_EN.md)**
<div align="center">
  <a href="https://github.com/SpiderMurphy20771001">
    <img src="./purifier_terminal.svg" alt="Safe Purifier V3.0 Black-Ice Terminal" width="100%" />
  </a>
</div>

# 🛡️ 華為 / 榮耀隱私淨化與續航管理工具包 V3.0

透過 Android Debug Bridge（ADB）管理華為與榮耀手機的預裝套件，無須 Root。工具涵蓋診斷回報、個人化推薦、跨裝置探索、內容識別及快應用跳轉等功能。

> **執行前請備份資料。** 停用或移除系統套件可能影響通知、搜尋、電源管理及其他功能。實際效果依機型、地區和韌體而異，無法保證續航改善、保固不受影響或資料完整還原。僅供技術交流，請自行評估風險。

[適用版本](#適用版本) · [核心功能](#核心功能) · [操作方式](#操作方式) · [套件對照表](#套件對照表) · [常見問題](#常見問題)

## 適用版本

以下為專案列出的適用範圍，尚未逐機型驗證。

| 品牌 | 系統 | 版本 | 適用情況 |
| --- | --- | --- | --- |
| 華為 | HarmonyOS | 2.0–4.2、4.3 | 依韌體而定 |
| 華為 | EMUI | 9、10、11 及海外版 12–14 | 依韌體而定 |
| 榮耀 | Magic UI | 3–6 | 依韌體而定 |
| 榮耀 | MagicOS | 7.0–9.0 | 依韌體而定 |
| 華為 | HarmonyOS NEXT | 5.0 以上 | 不適用本文件的 Android ADB 流程 |

## 核心功能

- **自動準備 ADB**。依專案說明，Windows 批次檔偵測不到 ADB 時，會透過 `curl.exe` 從 Google 下載 [Android SDK Platform-Tools](https://developer.android.com/tools/releases/platform-tools)。
- **限制背景活動**。依套件嘗試以 `appops` 限制通知及背景執行，並以 `pm uninstall --user 0` 或 `pm disable-user --user 0` 對使用者 0 移除或停用套件。使用者 0 不一定是目前操作的使用者。
- **保留應用程式市場**。設計目標是保留下載功能，同時限制部分通知與背景活動。請確認下載、更新是否正常。
- **提供還原腳本**。`2_一键恢复默认组件.bat` 用於嘗試恢復預設元件。重新啟用套件不一定能找回已刪除的資料。

## 操作方式

### 方法 A · Windows 批次檔

1. **確認清單並備份**。解壓縮發行包，先核對清理與還原腳本的內容。若有必須保留的功能，請先查閱下方套件對照表。
2. **開啟開發人員選項**。前往「設定 → 關於手機」，連續點選「版本號碼」7 次，依畫面提示完成。
3. **啟用 USB 偵錯**。前往「設定 → 系統與更新 → 開發人員選項」，開啟「USB 偵錯」。如果使用僅充電模式且裝置提供相關選項，再開啟「僅充電模式下允許 ADB 偵錯」。
4. **連接並授權**。使用支援資料傳輸的 USB 線連接可信任的電腦，解鎖手機，雙擊 `1_一键隐私净化_安全版.bat`。手機出現 USB 偵錯授權提示時，確認是這台電腦發起的請求再允許。一次性操作無須勾選永久授權。
5. **檢查結果**。等終端機顯示執行完畢，記下錯誤或失敗的套件名稱，再拔線並關閉 USB 偵錯。測試通知、應用程式市場和常用功能。

### 方法 B · Windows PowerShell

> **暫勿執行原稿。** 原稿的 ADB 下載位置指向 Google 首頁，並非 Platform-Tools 壓縮檔。變數與路徑也有缺損。以關鍵字篩選套件可能誤選同名的第三方應用程式。

如需核對裝置連線，可在已安裝 Platform-Tools 的資料夾中開啟 PowerShell，執行以下唯讀指令。它只列出裝置，不會清理套件。

```powershell
$adb = "$env:TEMP\adb\platform-tools\adb.exe"; if (!(Test-Path $adb)) { curl.exe -sLo "$env:TEMP\adb.zip" https://dl.google.com/android/repository/platform-tools-latest-windows.zip; Expand-Archive -Path "$env:TEMP\adb.zip" -DestinationPath "$env:TEMP\adb" -Force }; & $adb shell pm list packages | Select-String -Pattern "msdp|dmsdp|behaviorauth|iaware|synergy|collaborat|nearby|arengine|FloatTasks|hwdetectrepair|hwdiagnosis|hiview|android\.chr|UEInfoCheck|AutoRegSms|recsys|suggestion|intelligent|hicard|hiboard|pengine|contentsensor|magazine|ohos\.search|searchservice|qqlivehuawei|huawei\.bd|hihonor\.bd|imonitor|powergenie|totemweather|fastapp|famanager|gamebox|skytone|vassistant|hitouch" | ForEach-Object { $pkg = $_.Line.Replace("package:","").Trim(); Write-Host "Purging $pkg" -ForegroundColor Cyan; & $adb shell cmd appops set $pkg POST_NOTIFICATION ignore 2>$null; & $adb shell cmd appops set$pkg RUN_IN_BACKGROUND ignore 2>$null; &$adb shell pm uninstall --user 0 $pkg; &$adb shell pm disable
```

### 方法 C · WebADB 或 Shizuku 搭配 aShell

可在電腦瀏覽器的 WebADB 選擇 **Interactive Shell**，或在手機上以 Shizuku 搭配 aShell 檢查裝置套件。

> **暫勿執行原稿。** 迴圈中的變數已損壞。清單另含瀏覽器、天氣、遊戲、語音助理等元件，並會改動全域與安全設定。兩段原稿另存於校對檔，不作為安裝指令。

若只想查詢套件名稱，可在 Android Shell 中執行以下唯讀指令。

```sh
for p in com.huawei.msdp com.hihonor.msdp com.huawei.dmsdp com.hihonor.dmsdp com.huawei.behaviorauth com.hihonor.behaviorauth com.huawei.iaware com.hihonor.iaware com.huawei.synergy com.hihonor.synergy com.huawei.ohos.collaborationcenter com.hihonor.ohos.collaborationcenter com.huawei.nearby com.hihonor.nearby com.huawei.arengine.service com.hihonor.arengine.service com.huawei.android.FloatTasks com.hihonor.android.FloatTasks com.huawei.hwdetectrepair com.hihonor.hwdetectrepair com.huawei.hwdiagnosis com.hihonor.hwdiagnosis com.huawei.hiview com.huawei.hiviewtunnel com.hihonor.hiview com.hihonor.hiviewtunnel com.huawei.android.chr com.hihonor.android.chr com.huawei.android.UEInfoCheck com.hihonor.android.UEInfoCheck com.huawei.android.AutoRegSms com.hihonor.android.AutoRegSms com.huawei.recsys com.huawei.suggestion com.hihonor.recsys com.hihonor.suggestion com.huawei.intelligent com.huawei.hicard com.hihonor.intelligent com.hihonor.hiboard com.hihonor.hicard com.huawei.pengine com.huawei.contentsensor com.hihonor.pengine com.hihonor.contentsensor com.huawei.magazine com.hihonor.magazine com.huawei.search com.hihonor.search com.huawei.ohos.search com.huawei.searchservice com.tencent.qqlivehuawei com.huawei.bd com.hihonor.bd com.huawei.imonitor com.hihonor.imonitor com.huawei.powergenie com.huawei.android.totemweather com.hihonor.android.totemweather com.huawei.fastapp com.hihonor.fastapp com.huawei.ohos.famanager com.huawei.gamebox com.hihonor.gamebox com.huawei.skytone com.huawei.vassistant com.huawei.hitouch; do cmd appops set $p POST_NOTIFICATION ignore; cmd appops set $p RUN_IN_BACKGROUND ignore; cmd appops set $p RUN_ANY_IN_BACKGROUND ignore; pm uninstall --user 0 $p; pm disable-user --user 0 $p; done; for s in com.huawei.appmarket com.hihonor.appmarket com.huawei.hms.ads com.hihonor.hms.ads; do cmd appops set $s POST_NOTIFICATION ignore; cmd appops set $s RUN_IN_BACKGROUND ignore; done; settings put global send_action_app_error 0; settings put secure user_experience_involved 0
```

## 套件對照表

以下 22 組依原稿整理。斜線後部分名稱為簡寫，實際套件識別碼請以裝置為準。表格列出可能受影響的功能，無法單憑套件名稱判定資料收集或傳送行為。

| 套件名稱或簡寫 | 相關元件 | 停用後可能受影響的功能 |
| --- | --- | --- |
| `com.huawei.msdp` / `dmsdp` | 綜合感測資訊處理平台與分散式服務 | 步數、姿態感測或跨裝置功能 |
| `com.huawei.behaviorauth` | 行為特徵認證 | 依賴行為特徵的身分驗證 |
| `com.huawei.iaware` | iAware 系統資源管理 | 應用程式預載與背景調度 |
| `com.huawei.synergy` / `ohos.collaborationcenter` | 智慧協同與跨裝置協同中心 | 多螢幕協同與裝置連線 |
| `com.huawei.nearby` | 附近裝置探索 | 藍牙或 Wi-Fi 裝置探索 |
| `com.huawei.arengine.service` | 華為 AR 引擎 | 擴增實境應用程式 |
| `com.huawei.android.FloatTasks` | 懸浮導覽球 | 螢幕上的懸浮導覽操作 |
| `com.huawei.hwdetectrepair` | 智慧檢測 | 硬體自我檢測及維修診斷 |
| `com.huawei.hwdiagnosis` | 系統故障診斷 | 故障記錄與疑難排解 |
| `com.huawei.hiview` / `hiviewtunnel` | HiView 日誌與傳輸服務 | 診斷資料的收集與傳送 |
| `com.huawei.android.chr` | 通訊與網路診斷 | 網路異常記錄與回報 |
| `com.huawei.android.UEInfoCheck` | 使用者體驗資訊檢查 | 使用者體驗計畫 |
| `com.huawei.android.AutoRegSms` | 電信業者簡訊註冊 | 部分電信服務的自動註冊 |
| `com.huawei.recsys` / `suggestion` | 系統推薦服務 | 個人化建議與情境推薦 |
| `com.huawei.intelligent` / `hicard` | 智慧助手與資訊卡片 | 桌面最左側的資訊流 |
| `com.huawei.pengine` / `contentsensor` | 智慧感知與內容識別 | 依螢幕內容提供的情境功能 |
| `com.huawei.magazine` | 雜誌鎖屏 | 鎖定畫面桌布更新 |
| `com.huawei.ohos.search` / `searchservice` | 全域搜尋 | 桌面下拉搜尋與熱門關鍵字 |
| `com.tencent.qqlivehuawei` | 華為影片的騰訊影片外掛 | 相關影片內容或播放功能 |
| `com.huawei.bd` / `imonitor` | 使用者體驗與異常監控 | 統計與系統異常回報 |
| `com.huawei.fastapp` / `ohos.famanager` | 快應用中心與卡片管理 | 快應用連結與部分卡片 |
| `com.huawei.powergenie` | PowerGenie 電源管理 | 背景程序、耗電與溫度表現 |

## 常見問題

### 1. 會影響網銀、行動支付、指紋或人臉辨識嗎？

專案設計上避開 Google 行動服務（GMS）、HMS Core 的支付與帳號驗證功能、安全鍵盤及生物辨識元件。不同銀行與機型可能依賴其他服務，請保留備用登入方式並逐項測試。

### 2. LINE、WhatsApp 或微信還能收到通知嗎？

專案預計保留 HMS Push。若通知延遲，先檢查通知權限，再到「設定 → 應用程式與服務 → 應用程式啟動管理」，將相關應用程式設為「手動管理」，允許自動啟動與背景活動。選單名稱依系統版本而異。

### 3. 哪些變化最容易察覺？

- 桌面最左側的智慧助手可能空白或無法開啟。
- 桌面下拉全域搜尋可能失效。
- 雜誌鎖屏可能停止自動更新。
- 網頁連結可能不再自動開啟快應用。
- 多螢幕協同或智慧語音（小藝）可能無法使用。

### 4. 會影響 OTA 更新嗎？更新後要重新清理嗎？

對使用者 0 的套件操作通常不會直接改寫系統分割區，但仍須依實機確認 OTA 功能。大版本更新可能恢復部分元件或改變依賴關係。先檢查功能與新版套件清單，再決定是否重跑。

### 5. 如何找回想保留的功能？

備份現有資料後，核對並執行 `2_一键恢复默认组件.bat`，重新開機後測試。若日後要再次清理，先從清理清單排除需要的元件，例如語音助理（`vassistant`）或多螢幕協同（`synergy`）。

### 6. 找不到裝置或批次檔視窗一閃即逝，怎麼辦？

1. 確認 USB 線支援資料傳輸，必要時更換線材或連接埠。
2. 確認已啟用 USB 偵錯。若使用僅充電模式，檢查該模式的 ADB 偵錯選項。
3. 解鎖手機並確認授權提示。方法 B 的查詢結果若顯示 `unauthorized`，請在手機上核對電腦並授權。
4. 若視窗仍閃退，可從批次檔所在資料夾開啟終端機執行，以保留錯誤訊息。

### 6. 雙擊 `.bat` 腳本時提示「找不到裝置」或閃退怎麼辦？
請依序排查以下 3 點：
1. 確認手機傳輸線支援**資料傳輸**（部分行動電源附贈的短線僅有充電功能，沒有資料傳輸線芯）；
2. 確認手機端已在 **開發人員選項** 中同時開啟了 **【USB 偵錯】** 與 **【「僅充電」模式下允許 ADB 偵錯】**；
3. 檢查手機螢幕是否彈出了 **「是否允許 USB 偵錯」** 的授權提示視窗，務必點擊允許後再執行腳本。
