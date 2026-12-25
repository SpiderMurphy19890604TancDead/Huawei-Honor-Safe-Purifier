**[简体中文](README.md)** | **[繁體中文](README_TW.md)** | **[English](README_EN.md)**
# 🛡️ [V3.0] Huawei / Honor Ultimate Privacy Debloater & Battery Booster

> **Draft for review** — Device support, battery savings, warranty, payment compatibility and recovery claims have not been independently verified. Back up first. Methods B and C contain damaged commands and are preserved for reference only.

**Disclaimer:** For technical research and educational purposes only. Please back up your data before proceeding. **Use at your own risk.**

Designed specifically for **Huawei (HarmonyOS / EMUI)** and **Honor (MagicOS / Magic UI)** devices. Utilizing official Android ADB interfaces (**No Root, Warranty Safe, Zero Brick Risk**), this toolkit cuts off **25+ persistent background telemetry daemons, behavioral tracking sensors, cross-device beacons, silent SMS registration, screen-content scanners, ad-profiling engines, and intrusive Quick App redirects.**

**Contents** · [Compatibility](#compatibility) · [Features](#features) · [Methods](#methods) · [Packages](#packages) · [FAQ](#faq)

## Compatibility

| Platform | Versions listed | Support |
| --- | --- | --- |
| Huawei HarmonyOS | 2.0–4.2 / 4.3 | Listed |
| Huawei EMUI | 9–11 and Global 12–14 | Listed |
| Honor Magic UI / MagicOS | Magic UI 3–6 and MagicOS 7.0–9.0 | Listed |
| Huawei HarmonyOS NEXT | 5.0+ (non-AOSP) | Unsupported |

## Features

1. **Zero-Setup Auto ADB Deployment:** Built-in `curl.exe` fetcher automatically downloads official Google Platform-Tools if ADB is missing on your PC. Truly double-click and run.
2. **Triple-Lock Mechanism (Restrict + Uninstall + Freeze):** Combines `appops` (revokes notifications & background execution) + `pm uninstall --user 0` (removes from current user space) + `pm disable-user --user 0` (deep system freeze). Effectively neutralizes stubborn services greyed out in Settings (e.g., `msdp`).
3. **Tamed AppGallery:** Keeps Huawei/Honor AppGallery 100% functional for downloading apps while stripping its background auto-start and ad-push permissions.
4. **1-Click Lossless Restore:** Includes `2_一键恢复默认组件.bat` (Restore Script) to revert all changes within 3 seconds.

## Methods

### 🚀 Method A: Windows 1-Click Batch Script (Beginner Friendly)

1. **Enable USB Debugging on your phone:**
   * Go to **Settings** → **About phone** → Tap **Build number** 7 times until *"You are now a developer!"* appears.
   * Go back to **Settings** → **System & updates** → **Developer options** → Enable **USB debugging** and **Allow ADB debugging in charge only mode**.

2. **Connect & Run:**
   * Connect your phone to your PC via USB cable.
   * Extract the release archive and double-click **`1_一键隐私净化_安全版.bat`**.
   * Check **"Always allow from this computer"** on your phone prompt and tap **OK**. Wait ~10 seconds until completion, then unplug and turn off USB debugging.

### 💻 Method B: Windows PowerShell Native One-Liner (No Script Needed)

> **Do not run this snippet.** The pasted source has corrupted variable references. Verify against the original script before use.

Windows PowerShell over USB.

<details>
<summary>Original text for review only</summary>

```text
\$adb = "\(env:TEMP\adb\platform-tools\adb.exe"; if (!(Test-Path \)adb)) { curl.exe -sLo "\(env:TEMP\adb.zip" https://dl.google.com/android/repository/platform-tools-latest-windows.zip; Expand-Archive -Path "\)env:TEMP\adb.zip" -DestinationPath "\(env:TEMP\adb" -Force }; & \)adb shell pm list packages | Select-String -Pattern "msdp|dmsdp|behaviorauth|iaware|synergy|collaborat|nearby|arengine|FloatTasks|hwdetectrepair|hwdiagnosis|hiview|android\.chr|UEInfoCheck|AutoRegSms|recsys|suggestion|intelligent|hicard|hiboard|pengine|contentsensor|magazine|ohos\.search|searchservice|qqlivehuawei|huawei\.bd|hihonor\.bd|imonitor|powergenie|totemweather|fastapp|famanager|gamebox|skytone|vassistant|hitouch" | ForEach-Object { \$pkg = \(_.Line.Replace("package:","").Trim(); Write-Host "Purging \)pkg" -ForegroundColor Cyan; & adb shell cmd appops set pkg POST_NOTIFICATION ignore 2>\(null; &\)adb shell cmd appops set \(pkg RUN_IN_BACKGROUND ignore 2>\)null; & adb shell pm uninstall --user 0 pkg; & adb shell pm disable-user --user 0 pkg }; & \(adb shell settings put global send_action_app_error 0; &\)adb shell settings put secure user_experience_involved 0
```

</details>

### 📱 Method C: Wireless / On-Device via Shizuku or WebADB

> **Do not run this snippet.** The pasted source has corrupted variable references. Verify against the original script before use.

WebADB Interactive Shell or Shizuku with aShell.

<details>
<summary>Original text for review only</summary>

```text
for p in com.huawei.msdp com.hihonor.msdp com.huawei.dmsdp com.hihonor.dmsdp com.huawei.behaviorauth com.hihonor.behaviorauth com.huawei.iaware com.hihonor.iaware com.huawei.synergy com.hihonor.synergy com.huawei.ohos.collaborationcenter com.hihonor.ohos.collaborationcenter com.huawei.nearby com.hihonor.nearby com.huawei.arengine.service com.hihonor.arengine.service com.huawei.android.FloatTasks com.hihonor.android.FloatTasks com.huawei.hwdetectrepair com.hihonor.hwdetectrepair com.huawei.hwdiagnosis com.hihonor.hwdiagnosis com.huawei.hiview com.huawei.hiviewtunnel com.hihonor.hiview com.hihonor.hiviewtunnel com.huawei.android.chr com.hihonor.android.chr com.huawei.android.UEInfoCheck com.hihonor.android.UEInfoCheck com.huawei.android.AutoRegSms com.hihonor.android.AutoRegSms com.huawei.recsys com.huawei.suggestion com.hihonor.recsys com.hihonor.suggestion com.huawei.intelligent com.huawei.hicard com.hihonor.intelligent com.hihonor.hiboard com.hihonor.hicard com.huawei.pengine com.huawei.contentsensor com.hihonor.pengine com.hihonor.contentsensor com.huawei.magazine com.hihonor.magazine com.huawei.search com.hihonor.search com.huawei.ohos.search com.huawei.searchservice com.tencent.qqlivehuawei com.huawei.bd com.hihonor.bd com.huawei.imonitor com.hihonor.imonitor com.huawei.powergenie com.huawei.android.totemweather com.hihonor.android.totemweather com.huawei.fastapp com.hihonor.fastapp com.huawei.ohos.famanager com.huawei.browser com.hihonor.browser com.huawei.gamebox com.hihonor.gamebox com.huawei.skytone com.huawei.vassistant com.huawei.hitouch; do cmd appops set \$p POST_NOTIFICATION ignore; cmd appops set \(p RUN_IN_BACKGROUND ignore; cmd appops set\)p RUN_ANY_IN_BACKGROUND ignore; pm uninstall --user 0 p; pm disable-user --user 0 p; done; for s in com.huawei.appmarket com.hihonor.appmarket com.huawei.hms.ads com.hihonor.hms.ads; do cmd appops set \(s POST_NOTIFICATION ignore; cmd appops set\)s RUN_IN_BACKGROUND ignore; done; settings put global send_action_app_error 0; settings put secure user_experience_involved 0
```

</details>

## Packages

The table groups related packages. It is not an exhaustive list of script targets. Method C also lists browser, weather and voice assistant packages.

| Package or group | Description & background behavior |
| --- | --- |
| `com.huawei.msdp` / `dmsdp` | Mobile Sensing Development Platform & Distributed Service (Greyed-out persistent daemon aggregating gyroscope, step, and posture sensors) |
| `com.huawei.behaviorauth` | Behavioral Authentication (Silently profiles grip posture, swipe trajectories, and usage habits) |
| `com.huawei.iaware` | System Behavior Prediction & Habit Learning Engine |
| `com.huawei.synergy` / `ohos.collaborationcenter` | Multi-Screen Collaboration Center (Constantly scans for nearby device connection requests) |
| `com.huawei.nearby` | Nearby Device Discovery (Continuous Bluetooth & Wi-Fi beacon broadcasting/scanning) |
| `com.huawei.arengine.service` | Huawei AR Engine Daemon (Runs persistently even if you never use AR apps) |
| `com.huawei.android.FloatTasks` | Navigation Dock (Redundant floating UI overlay) |
| `com.huawei.hwdetectrepair` | Smart Diagnosis (Hardware self-check & telemetry reporting) |
| `com.huawei.hwdiagnosis` | System Fault Diagnostic Log Collector |
| `com.huawei.hiview` / `hiviewtunnel` | Core Telemetry Log Collector & Encrypted Upload Tunnel |
| `com.huawei.android.chr` | Commercial Health Reporting (Background network & carrier history reporting) |
| `com.huawei.android.UEInfoCheck` | User Experience Info Checker |
| `com.huawei.android.AutoRegSms` | Carrier Silent SMS Registration (Sends silent background SMS to carriers upon SIM changes) |
| `com.huawei.recsys` / `suggestion` | Personalized Ad & Scenario Recommendation Engine |
| `com.huawei.intelligent` / `hicard` | Huawei Assistant / Today Minus-One Screen & News Feed (Heavy RAM usage & feed ads) |
| `com.huawei.pengine` / `contentsensor` | Awareness Engine & Screen Content Recognition Sensor (Scans on-screen content in real time) |
| `com.huawei.magazine` | Magazine Unlock (Downloads lockscreen wallpapers and ads in the background) |
| `com.huawei.ohos.search` / `searchservice` | Global Search & Trending Ad Feed (Pull-down search bloat & hot search ads) |
| `com.tencent.qqlivehuawei` | Built-in Tencent Video Plugin for Huawei Video |
| `com.huawei.bd` / `imonitor` | User Experience Big Data & Exception Monitor |
| `com.huawei.fastapp` / `ohos.famanager` | Quick App Center & Card Manager (Prevents web pages from hijacking links into Quick Apps) |
| `com.huawei.powergenie` | PowerGenie (Removes aggressive background killing and thermal frame-rate throttling) |

## FAQ

### 1. Will this break banking apps, mobile payments, or biometric authentication?

**No.** This toolkit only targets built-in telemetry daemons, ad engines, and bloatware services. It **does not touch** Google Mobile Services (GMS), core HMS authentication/payment modules, secure keyboards, or fingerprint/face unlock components. Banking apps, Google Pay, and daily apps will continue to work normally.

### 2. Will I still receive push notifications from messaging apps (WhatsApp, Telegram, WeChat, etc.)?

**Yes.** System-level push infrastructure (HMS Push) remains intact. If you notice delayed notifications on a specific app, go to **Settings → Apps & services → App launch**, switch that app to **Manage manually**, and enable **Auto-launch** and **Run in background**.

### 3. What visible features will be disabled after running the script?

Features dependent on the removed background daemons will stop working as expected:

* **Huawei Assistant / Today (Minus-One Screen)** on the far left of the home screen will be blank or disabled;
* **Pull-down Global Search** on the home screen will be disabled;
* **Magazine Unlock** (auto-updating lockscreen wallpapers/ads) will stop refreshing;
* **Quick App auto-redirects** from mobile browsers will be blocked;
* **Multi-Screen Collaboration** and **Celia Voice Assistant** will be unavailable.

### 4. Does this affect official OTA system updates?

* **OTA Safe:** Because all commands run in user space (`--user 0`) via official ADB interfaces without modifying the `/system` partition, you can still receive and install official OTA updates normally.
* **Post-Update Tip:** Major OS updates may re-enable some system packages. Simply run the script again after a major update if needed.

### 5. What if I want a specific built-in feature (like Voice Assistant or Multi-Screen Collaboration) back?

Run **`2_一键恢复默认组件.bat`** and reboot your device to restore all packages to their factory state within seconds. If you only want to keep specific features, remove their package names from the script (e.g., `vassistant` for Voice Assistant or `synergy` for Multi-Screen Collaboration) before running it.

### 6. Why does the script say "device not found" or close immediately?

Please check the following:

1. Make sure your USB cable supports **data transfer** (some charging-only cables lack data wires);
2. Ensure both **USB debugging** and **Allow ADB debugging in charge only mode** are enabled in **Developer options**;
3. Unlock your phone screen and tap **Allow** on the *"Allow USB debugging?"* RSA authorization prompt.
