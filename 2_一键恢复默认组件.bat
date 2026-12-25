@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
title [V3.0] 华为 / 荣耀 默认系统组件一键无损恢复工具
color 0E

echo ============================================================================
echo   [V3.0] 华为 / 荣耀 默认系统组件无损恢复程序 (后悔药)
echo ============================================================================
echo.

set "ADB_DIR=%TEMP%\HuaweiHonorPurifier_ADB"
set "ADB_EXE=%ADB_DIR%\platform-tools\adb.exe"
set "ADB_ZIP=%ADB_DIR%\adb.zip"

if exist "adb.exe" (
    set "ADB_EXE=adb.exe"
) else if not exist "%ADB_EXE%" (
    echo [*] 正在拉取官方精简 ADB 组件...
    if not exist "%ADB_DIR%" mkdir "%ADB_DIR%"
    curl.exe -L --retry 3 -o "%ADB_ZIP%" "https://dl.google.com/android/repository/platform-tools-latest-windows.zip"
    powershell -NoProfile -Command "Expand-Archive -Path '%ADB_ZIP%' -DestinationPath '%ADB_DIR%' -Force"
)

:CHECK_DEVICE
"%ADB_EXE%" start-server >nul 2>&1
set "DEV_STATE="
for /f "skip=1 tokens=1,2" %%a in ('"%ADB_EXE%" devices') do (
    if "%%b"=="device" set "DEV_STATE=device"
    if "%%b"=="unauthorized" set "DEV_STATE=unauthorized"
)

if "%DEV_STATE%"=="unauthorized" (
    echo [!] 请在手机屏幕弹窗中点击【允许 USB 调试】后按任意键继续...
    pause >nul
    goto CHECK_DEVICE
)

if not "%DEV_STATE%"=="device" (
    echo [!] 未检测到手机连接，请确认已开启【USB 调试】并连好数据线，按任意键重试...
    pause >nul
    goto CHECK_DEVICE
)

echo [+] 设备已连接，正在为您无损解冻并重挂所有系统默认组件...
echo ----------------------------------------------------------------------------

set "PACKAGES=com.huawei.msdp com.hihonor.msdp com.huawei.dmsdp com.hihonor.dmsdp"
set "PACKAGES=%PACKAGES% com.huawei.behaviorauth com.hihonor.behaviorauth com.huawei.iaware com.hihonor.iaware"
set "PACKAGES=%PACKAGES% com.huawei.synergy com.hihonor.synergy com.huawei.ohos.collaborationcenter com.hihonor.ohos.collaborationcenter"
set "PACKAGES=%PACKAGES% com.huawei.nearby com.hihonor.nearby com.huawei.arengine.service com.hihonor.arengine.service"
set "PACKAGES=%PACKAGES% com.huawei.android.FloatTasks com.hihonor.android.FloatTasks com.huawei.hwdetectrepair com.hihonor.hwdetectrepair"
set "PACKAGES=%PACKAGES% com.huawei.hwdiagnosis com.hihonor.hwdiagnosis com.huawei.hiview com.huawei.hiviewtunnel com.hihonor.hiview com.hihonor.hiviewtunnel"
set "PACKAGES=%PACKAGES% com.huawei.android.chr com.hihonor.android.chr com.huawei.android.UEInfoCheck com.hihonor.android.UEInfoCheck"
set "PACKAGES=%PACKAGES% com.huawei.android.AutoRegSms com.hihonor.android.AutoRegSms com.huawei.recsys com.huawei.suggestion com.hihonor.recsys com.hihonor.suggestion"
set "PACKAGES=%PACKAGES% com.huawei.intelligent com.huawei.hicard com.hihonor.intelligent com.hihonor.hiboard com.hihonor.hicard"
set "PACKAGES=%PACKAGES% com.huawei.pengine com.huawei.contentsensor com.hihonor.pengine com.hihonor.contentsensor"
set "PACKAGES=%PACKAGES% com.huawei.magazine com.hihonor.magazine com.huawei.search com.hihonor.search com.huawei.ohos.search com.huawei.searchservice"
set "PACKAGES=%PACKAGES% com.tencent.qqlivehuawei com.huawei.bd com.hihonor.bd com.huawei.imonitor com.hihonor.imonitor"
set "PACKAGES=%PACKAGES% com.huawei.powergenie com.huawei.android.totemweather com.hihonor.android.totemweather"
set "PACKAGES=%PACKAGES% com.huawei.fastapp com.hihonor.fastapp com.huawei.ohos.famanager com.huawei.gamebox com.hihonor.gamebox"
set "PACKAGES=%PACKAGES% com.huawei.skytone com.huawei.vassistant com.huawei.hitouch com.huawei.browser com.hihonor.browser"

for %%p in (%PACKAGES%) do (
    echo [Restoring] 正在恢复组件与权限: %%p
    "%ADB_EXE%" shell cmd package install-existing %%p >nul 2>&1
    "%ADB_EXE%" shell pm enable %%p >nul 2>&1
    "%ADB_EXE%" shell cmd appops set %%p POST_NOTIFICATION allow >nul 2>&1
    "%ADB_EXE%" shell cmd appops set %%p RUN_IN_BACKGROUND allow >nul 2>&1
    "%ADB_EXE%" shell cmd appops set %%p RUN_ANY_IN_BACKGROUND allow >nul 2>&1
)

for %%s in (com.huawei.appmarket com.hihonor.appmarket com.huawei.hms.ads com.hihonor.hms.ads) do (
    "%ADB_EXE%" shell cmd appops set %%s POST_NOTIFICATION allow >nul 2>&1
    "%ADB_EXE%" shell cmd appops set %%s RUN_IN_BACKGROUND allow >nul 2>&1
    "%ADB_EXE%" shell cmd appops set %%s RUN_ANY_IN_BACKGROUND allow >nul 2>&1
)

color 0A
echo.
echo ============================================================================
echo   [√] 所有系统默认组件与后台权限已恢复完毕！
echo   请立即【重启手机】以使负一屏、全局搜索及系统服务重新加载生效。
echo ============================================================================
pause
