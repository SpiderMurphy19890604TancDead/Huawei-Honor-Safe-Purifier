**[简体中文](README.md)** | **[繁體中文](README_TW.md)** | **[English](README_EN.md)**

# 🛡️ 【V3.0】華為 / 榮耀 深度隱私淨網與續航狂飆工具包 (終極完全體一鍵清理收錄版)

僅供技術交流，操作前請務必備份資料，自行承擔風險（Use at your own risk）。

本工具包專為 **華為 (Huawei / HarmonyOS)** 與 **榮耀 (Honor / MagicOS)** 手機用戶打造。透過官方 Android ADB 介面（**免 Root、不破保固、絕不變磚**），一鍵物理掐斷背景常駐的 **25+ 核心遙測內鬼、感測器與行為習慣監控、跨裝置掃描信標、靜默簡訊註冊、螢幕內容識別感測器、推銷畫像引擎以及流氓快應用跳轉**。

**適用版本範圍：**
華為 HarmonyOS 2.0 – 4.2 / 4.3 ，
華為 EMUI 9 / 10 / 11（及海外版 EMUI 12–14）**基本通用**。 	
榮耀 Magic UI 3–6 / MagicOS 7.0 – 9.0 ， 
華為 HarmonyOS NEXT（純血鴻蒙 5.0+） **通常無效**。 

**✨ V3.0 終極安全版核心亮點：**
1. **免裝 ADB 極速部署**：腳本內建 `curl.exe` 原生極速拉取引擎，電腦沒裝 ADB 會自動從 Google 官方下載精簡元件，真正實現「雙擊即用」。
2. **三重物理枷鎖（先解除安裝再冰封）**：同時執行 `appops`（剝奪通知與背景執行權）+ `pm uninstall --user 0`（當前使用者空間移除）+ `pm disable-user --user 0`（底層強制冰封停用），徹底攻克系統介面鎖死灰色的頑固元件（如綜合感測資訊處理平台 `msdp`）。
3. **馴服應用程式市場**：100% 保留華為/榮耀應用程式市場日常下載 App 功能，但單獨剝奪其背景自啟與廣告推播權限。
4. **隨時無損還原**：內附 `2_一键恢复默认组件.bat`，3 秒恢復預設狀態。

---

## 🚀 方法 A：電腦端雙擊傻瓜式教學（新手 2 分鐘搞定）

1. **開啟手機【USB 偵錯】**：
   - 開啟手機 **設定** -> **關於手機** -> 連續點擊 **版本號碼** 7 次（提示「您已處於開發人員模式」）。
   - 返回 **設定** -> **系統與更新** -> **開發人員選項** -> 開啟 **【USB 偵錯】** 與 **【「僅充電」模式下允許 ADB 偵錯】**。
2. **連接電腦並雙擊執行**：
   - 將手機用傳輸線連上電腦，解壓縮本壓縮檔，雙擊執行 **`1_一键隐私净化_安全版.bat`**。
   - 手機螢幕彈出授權視窗時，勾選 **「一律允許透過這台電腦進行」** 並點擊 **確定**，等待 10 秒跑完程式碼後拔掉傳輸線並關閉【USB 偵錯】即可！

---

## 💻 方法 B：Windows PowerShell 免腳本原生一鍵流（零語法報錯版）

如果你不想建立 `.bat` 檔案，只需將手機連上電腦，按下鍵盤 `Win + X` 開啟 **終端機 (PowerShell)**，直接整段複製貼上下方這行原生指令並按 Enter 即可（自動拉取 ADB 並繞過 PowerShell 大括號變數衝突）：

```powershell
\$adb = "\(env:TEMP\adb\platform-tools\adb.exe"; if (!(Test-Path \)adb)) { curl.exe -sLo "\(env:TEMP\adb.zip" https://google.com; Expand-Archive -Path "\)env:TEMP\adb.zip" -DestinationPath "\(env:TEMP\adb" -Force }; & \)adb shell pm list packages | Select-String -Pattern "msdp|dmsdp|behaviorauth|iaware|synergy|collaborat|nearby|arengine|FloatTasks|hwdetectrepair|hwdiagnosis|hiview|android\.chr|UEInfoCheck|AutoRegSms|recsys|suggestion|intelligent|hicard|hiboard|pengine|contentsensor|magazine|ohos\.search|searchservice|qqlivehuawei|huawei\.bd|hihonor\.bd|imonitor|powergenie|totemweather|fastapp|famanager|gamebox|skytone|vassistant|hitouch" | ForEach-Object { \$pkg = \(_.Line.Replace("package:","").Trim(); Write-Host "Purging \)pkg" -ForegroundColor Cyan; & adb shell cmd appops set pkg POST_NOTIFICATION ignore 2>\(null; &\)adb shell cmd appops set \(pkg RUN_IN_BACKGROUND ignore 2>\)null; & adb shell pm uninstall --user 0 pkg; & adb shell pm disable-user --user 0 pkg }; & \(adb shell settings put global send_action_app_error 0; &\)adb shell settings put secure user_experience_involved 0
Use code with caution.

📱 方法 C：純手機端 Shizuku / 網頁版 WebADB 一行流程式碼

如果你在電腦瀏覽器開啟 ya-webadb.com（點 Interactive Shell），或者在手機上使用 Shizuku + aShell，直接複製貼上下方這段 V3.0 濃縮程式碼並執行即可：
🔥 V3.0 一鍵深度淨化一行流程式碼：
sh
for p in com.huawei.msdp com.hihonor.msdp com.huawei.dmsdp com.hihonor.dmsdp com.huawei.behaviorauth com.hihonor.behaviorauth com.huawei.iaware com.hihonor.iaware com.huawei.synergy com.hihonor.synergy com.huawei.ohos.collaborationcenter com.hihonor.ohos.collaborationcenter com.huawei.nearby com.hihonor.nearby com.huawei.arengine.service com.hihonor.arengine.service com.huawei.android.FloatTasks com.hihonor.android.FloatTasks com.huawei.hwdetectrepair com.hihonor.hwdetectrepair com.huawei.hwdiagnosis com.hihonor.hwdiagnosis com.huawei.hiview com.huawei.hiviewtunnel com.hihonor.hiview com.hihonor.hiviewtunnel com.huawei.android.chr com.hihonor.android.chr com.huawei.android.UEInfoCheck com.hihonor.android.UEInfoCheck com.huawei.android.AutoRegSms com.hihonor.android.AutoRegSms com.huawei.recsys com.huawei.suggestion com.hihonor.recsys com.hihonor.suggestion com.huawei.intelligent com.huawei.hicard com.hihonor.intelligent com.hihonor.hiboard com.hihonor.hicard com.huawei.pengine com.huawei.contentsensor com.hihonor.pengine com.hihonor.contentsensor com.huawei.magazine com.hihonor.magazine com.huawei.search com.hihonor.search com.huawei.ohos.search com.huawei.searchservice com.tencent.qqlivehuawei com.huawei.bd com.hihonor.bd com.huawei.imonitor com.hihonor.imonitor com.huawei.powergenie com.huawei.android.totemweather com.hihonor.android.totemweather com.huawei.fastapp com.hihonor.fastapp com.huawei.ohos.famanager com.huawei.browser com.hihonor.browser com.huawei.gamebox com.hihonor.gamebox com.huawei.skytone com.huawei.vassistant com.huawei.hitouch; do cmd appops set \$p POST_NOTIFICATION ignore; cmd appops set \(p RUN_IN_BACKGROUND ignore; cmd appops set\)p RUN_ANY_IN_BACKGROUND ignore; pm uninstall --user 0 p; pm disable-user --user 0 p; done; for s in com.huawei.appmarket com.hihonor.appmarket com.huawei.hms.ads com.hihonor.hms.ads; do cmd appops set \(s POST_NOTIFICATION ignore; cmd appops set\)s RUN_IN_BACKGROUND ignore; done; settings put global send_action_app_error 0; settings put secure user_experience_involved 0
Use code with caution.

🔍 V3.0 深度拔除內鬼處理程序全清單


套件名稱 (Package Name)	真實身分與背景行為
com.huawei.msdp / dmsdp
	【綜合感測資訊處理平台】與分散式跨裝置服務（UI 介面鎖死灰色的頑固背景，彙整陀螺儀/步數/姿態等全部感測器資料）
com.huawei.behaviorauth
	【BehaviorAuth】行為特徵認證（背景靜默記錄使用者握持姿勢、滑動軌跡與使用習慣特徵）
com.huawei.iaware
	系統背景行為預測與使用者習慣學習分析引擎
com.huawei.synergy / ohos.collaborationcenter
	【智慧協同】與跨裝置協同中心（常駐背景掃描監聽周邊裝置連線請求）
com.huawei.nearby
	附近裝置探索服務（背景持續透過藍牙與 Wi-Fi 廣播並掃描周圍裝置信標）
com.huawei.arengine.service
	【AREngineServer】華為 AR 視覺引擎背景服務（非 AR 遊戲玩家完全無用卻常駐背景）
com.huawei.android.FloatTasks
	系統懸浮導覽球元件（冗餘桌面懸浮外掛）
com.huawei.hwdetectrepair
	【智慧檢測】本尊（硬體自我檢測與背景狀態回報元件）
com.huawei.hwdiagnosis
	系統故障診斷日誌收集器（背景高頻抓取診斷資料）
com.huawei.hiview / hiviewtunnel
	華為底層核心遙測日誌收集與加密上傳通道（內鬼頭子）
com.huawei.android.chr
	通訊與網路歷史紀錄背景回報服務（Commercial Health Reporting）
com.huawei.android.UEInfoCheck
	使用者體驗資訊收集檢查器（User Experience Info Check）
com.huawei.android.AutoRegSms
	電信業者背景靜默發簡訊註冊服務（極易在不知情下洩漏手機號碼）
com.huawei.recsys / suggestion
	個人化廣告與系統級情境推薦引擎（使用者推銷畫像核心）
com.huawei.intelligent / hicard
	負一屏智慧助手與資訊卡片流（常駐背景佔用記憶體與推播廣告）
com.huawei.pengine / contentsensor
	智慧感知引擎與螢幕內容識別感測器（即時掃描你在看什麼內容）
com.huawei.magazine
	雜誌鎖屏與鎖屏廣告畫報（背景偷跑流量下載桌布與廣告）
com.huawei.ohos.search / searchservice
	鴻蒙下拉全域搜尋與熱搜詞廣告服務（桌面下拉熱搜流氓推廣）
com.tencent.qqlivehuawei
	華為影片內建騰訊視頻客製化外掛（純臃腫廣告外掛）
com.huawei.bd / imonitor
	使用者體驗大數據計畫與系統異常監控回報
com.huawei.fastapp / ohos.famanager
	快應用中心與卡片管理器（防網頁劫持自動秒開流氓快應用）
com.huawei.powergenie
	省電精靈（解除背景誤殺與溫控鎖幀，滿血釋放效能）

---
```
## ❓ 常見問題解答 (FAQ)

### 1. 清理後會影響網路銀行 App、行動支付或指紋/人臉辨識嗎？
**完全不影響。** 本腳本僅針對華為/榮耀內建的廣告推銷、數據遙測及冗餘助手元件進行限制，**不會觸碰** Google 服務框架（GMS）、華為行動服務核心（HMS Core 支付與帳號驗證模組）、系統安全鍵盤或生物辨識元件。各類銀行 App、LINE、行動支付及日常應用程式皆可正常運作。

### 2. 清理後 LINE、WhatsApp、微信等通訊軟體還能正常收到訊息推播嗎？
**可以正常接收。** 腳本保留了華為系統級推播服務（HMS Push），不影響第三方 App 透過系統通道接收離線訊息。若發現特定軟體收不到通知，只需前往 **設定 -> 應用程式與服務 -> 應用程式啟動管理** 中將該 App 改為「手動管理」並允許自啟動與背景活動即可。

### 3. 清理後會對日常使用產生哪些可見變化？
部分依託上述背景元件的功能將被停用，屬於正常現象：
* 桌面最左側的**負一屏（智慧助手/資訊流）**將無法滑出或顯示為空白；
* 桌面下拉的**全域搜尋**功能將被停用；
* 鎖定畫面的**雜誌鎖屏（自動更換桌布與廣告）**將停止更新；
* 瀏覽網頁點擊連結時**不會再自動跳轉流氓快應用**；
* **多螢幕協同 / 智慧語音（小藝）**等跨裝置與語音助理功能將無法使用。

### 4. 執行腳本後會影響系統 OTA 更新嗎？更新後需要重新清理嗎？
* **不影響系統更新**：所有操作皆基於官方 ADB 介面在當前使用者空間（`--user 0`）執行，未修改系統磁區，手機依然可以正常接收與安裝官方 OTA 系統更新。
* **大版本更新後建議重跑一次**：系統進行大版本 OTA 更新時，部分被停用的系統元件可能會被官方安裝包重新喚醒，屆時重新執行一次本腳本即可。

### 5. 如果清理後發現某個內建功能（如語音助理、多螢幕協同）我還想用，怎麼辦？
直接雙擊執行工具包內的 **`2_一键恢复默认组件.bat`**，等待幾秒鐘並重新開機，所有被停用的系統元件都會 100% 恢復原狀；或者在還原後手動從腳本清單中刪除你想保留的對應套件名稱（例如 `vassistant` 為語音助理、`synergy` 為多螢幕協同）再重新執行即可。

### 6. 雙擊 `.bat` 腳本時提示「找不到裝置」或閃退怎麼辦？
請依序排查以下 3 點：
1. 確認手機傳輸線支援**資料傳輸**（部分行動電源附贈的短線僅有充電功能，沒有資料傳輸線芯）；
2. 確認手機端已在 **開發人員選項** 中同時開啟了 **【USB 偵錯】** 與 **【「僅充電」模式下允許 ADB 偵錯】**；
3. 檢查手機螢幕是否彈出了 **「是否允許 USB 偵錯」** 的授權提示視窗，務必點擊允許後再執行腳本。
