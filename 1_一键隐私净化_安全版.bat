@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
title [V3.0] 华为 / 荣耀 深度隐私净网与续航工具包 - 安全净化主程序
color 0B

echo ============================================================================
echo   [V3.0] 华为 / 荣耀 深度隐私净网与续航工具包 (免 Root 安全保留应用市场)
echo ============================================================================
echo.

:: 1. 检测并自动拉取 Google 官方精简 ADB 组件
set "ADB_DIR=%TEMP%\HuaweiHonorPurifier_ADB"
set "ADB_EXE=%ADB_DIR%\platform-tools\adb.exe"
set "ADB_ZIP=%ADB_DIR%\adb.zip"

if exist "adb.exe" (
    set "ADB_EXE=adb.exe"
    echo [*] 检测到当前目录已自带 adb.exe，直接调用本地组件...
) else if exist "%ADB_EXE%" (
    echo [*] 检测到系统缓存目录已有 ADB 组件，直接调用...
) else (
    echo [*] 电脑未安装 ADB，正在通过内置 curl 极速拉取 Google 官方 platform-tools...
    if not exist "%ADB_DIR%" mkdir "%ADB_DIR%"
    curl.exe -L --retry 3 -o "%ADB_ZIP%" "https://dl.google.com/android/repository/platform-tools-latest-windows.zip"
    if errorlevel 1 (
        color 0C
        echo [!] 下载官方 ADB 组件失败，请检查网络连接，或手动将 adb.exe 放入本脚本同级目录。
        pause
        exit /b 1
    )
    echo [*] 正在解压 ADB 组件...
    powershell -NoProfile -Command "Expand-Archive -Path '%ADB_ZIP%' -DestinationPath '%ADB_DIR%' -Force"
    if not exist "%ADB_EXE%" (
        color 0C
        echo [!] ADB 解压失败，请尝试关闭杀毒软件拦截后重试。
        pause
        exit /b 1
    )
    echo [+] 官方 ADB 组件部署完成！
)

echo.
echo [*] 正在启动 ADB 服务并检测手机连接...
echo     请确保手机已开启【USB 调试】与【“仅充电”模式下允许 ADB 调试】
echo     并在手机屏幕弹窗中勾选【始终允许】后点击确定！
echo.

:CHECK_DEVICE
"%ADB_EXE%" start-server >nul 2>&1
set "DEV_STATE="
for /f "skip=1 tokens=1,2" %%a in ('"%ADB_EXE%" devices') do (
    if "%%b"=="device" set "DEV_STATE=device"
    if "%%b"=="unauthorized" set "DEV_STATE=unauthorized"
)

if "%DEV_STATE%"=="unauthorized" (
    color 0E
    echo [!] 检测到手机已连接，但尚未授权！请看一眼手机屏幕，点击【允许 USB 调试】...
    pause
    color 0B
    goto CHECK_DEVICE
)

if not "%DEV_STATE%"=="device" (
    color 0E
    echo [!] 暂未检测到已连接的华为/荣耀设备！
    echo     排查建议：1. 确认数据线支持数据传输  2. 确认已开启“仅充电模式下允许ADB调试”
    echo     准备好后按任意键重新检测...
    pause >nul
    color 0B
    goto CHECK_DEVICE
)

echo [+] 设备连接成功！即将开始执行 V3.0 三重物理枷锁净化...
echo     (提示：显示 Failure [not installed for 0] 代表您的机型未预装该包，属正常跳过)
echo ----------------------------------------------------------------------------

:: 2. 定义 V3.0 核心遥测、快应用、行为监控与广告组件清单 (华为/荣耀双栈覆盖)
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
set "PACKAGES=%PACKAGES% com.huawei.skytone com.huawei.vassistant com.huawei.hitouch"

:: 3. 循环施加三重枷锁：剥夺通知与后台权 -> 当前用户空间移除 -> 底层冰封停用
for %%p in (%PACKAGES%) do (
    echo [Purging] 正在拔除并冰封: %%p
    "%ADB_EXE%" shell cmd appops set %%p POST_NOTIFICATION ignore >nul 2>&1
    "%ADB_EXE%" shell cmd appops set %%p RUN_IN_BACKGROUND ignore >nul 2>&1
    "%ADB_EXE%" shell cmd appops set %%p RUN_ANY_IN_BACKGROUND ignore >nul 2>&1
    "%ADB_EXE%" shell pm uninstall --user 0 %%p >nul 2>&1
    "%ADB_EXE%" shell pm disable-user --user 0 %%p >nul 2>&1
)

echo.
echo [*] 正在驯服官方应用市场与广告服务（保留正常下载更新功能，掐断后台推送与自启）...
for %%s in (com.huawei.appmarket com.hihonor.appmarket com.huawei.hms.ads com.hihonor.hms.ads) do (
    "%ADB_EXE%" shell cmd appops set %%s POST_NOTIFICATION ignore >nul 2>&1
    "%ADB_EXE%" shell cmd appops set %%s RUN_IN_BACKGROUND ignore >nul 2>&1
    "%ADB_EXE%" shell cmd appops set %%s RUN_ANY_IN_BACKGROUND ignore >nul 2>&1
)

echo [*] 正在关闭系统全局错误日志上报与用户体验改进计划开关...
"%ADB_EXE%" shell settings put global send_action_app_error 0 >nul 2>&1
"%ADB_EXE%" shell settings put secure user_experience_involved 0 >nul 2>&1

color 0A
echo.
echo ============================================================================
echo   [√] V3.0 深度隐私净化已全部执行完毕！
echo   建议现在重启一次手机以彻底释放后台驻留内存，并关闭【USB 调试】开关。
echo   如需恢复某项自带功能，随时运行同目录下的【2_一键恢复默认组件.bat】即可。
echo ============================================================================
pause
