#!/usr/bin/env bash
# ============================================================
# 小米钱包移植 · 新设备一键部署脚本（在电脑侧运行，bash / Git-Bash / WSL）
# 用法: ./deploy.sh
# 前置: adb 在 PATH；设备已 root + 已装 LSPosed；本脚本与 app/ apk/ 同级
# 注意: 小米 App 用官方签名不可重签；模块用 debug 签名
# ============================================================
set -e
ADB=${ADB:-adb}

echo "== [0/6] 设备检查 =="
$ADB devices
SDK=$($ADB shell getprop ro.build.version.sdk | tr -d '\r')
ABI=$($ADB shell getprop ro.product.cpu.abi | tr -d '\r')
echo "sdk=$SDK abi=$ABI"
$ADB shell su -c id || { echo "!! 无 root"; exit 1; }

echo "== [0] 备份 =="
$ADB shell su -c "cp /data/adb/lspd/config/modules_config.db /sdcard/modules_config.db.bak 2>/dev/null || true"
$ADB shell su -c "cp /data/user/0/com.android.nfc/shared_prefs/NfcServiceVendorPrefs.xml /sdcard/NfcServiceVendorPrefs.bak 2>/dev/null || true"

echo "== [1/6] 安装小米 App（账号 → TSM → 钱包）=="
$ADB install -r app/MIUIXiaomiAccount.apk
$ADB install -r app/MITSMClient_26.10.09.4.f.apk
$ADB install -r app/MiPayWallet_6.114.0.5756.2747.apk

echo "== [2/6] 安装兼容层模块 =="
$ADB push apk/compat_full_A1-A2-A3.apk /data/local/tmp/compat.apk
$ADB shell su -c "pm install -r /data/local/tmp/compat.apk"
APKPATH=$($ADB shell pm path cn.syhx.lunariswalletcompat | sed 's/package://' | tr -d '\r')
echo "!! 兼容层 apk_path = $APKPATH"
echo "!! 请在 LSPosed 管理器里：启用模块 + 勾选 scope:"
echo "   android, com.android.se, com.android.nfc, com.miui.tsmclient, com.xiaomi.account, system"
echo "   并把 db 的 apk_path 改成上面的路径（改完需 reboot）；脚本不自动改 db，避免 WAL 冲突。"

echo "== [3/6] 关键开关 =="
$ADB shell su -c 'settings put global nfc_multise_active "Embedded SE"'
$ADB shell su -c 'mkdir -p /data/oplus/os && printf "supportQuickStart=true\n" > /data/oplus/os/walletdata && chmod 644 /data/oplus/os/walletdata && chown system:system /data/oplus/os/walletdata'
$ADB shell su -c "pm grant com.miui.tsmclient android.permission.READ_PHONE_STATE 2>/dev/null || true"

echo "== [4/6] 完成，请重启设备 =="
echo "   adb reboot   然后【手动解锁屏幕】再用"
echo "== [5/6] 重启解锁后验证 =="
echo "   bash scripts/device/nfc_verify_route.sh  (在设备侧 su -c 跑)  或  dumpsys nfc | grep -A6 dumpRoutingTable"
echo "== [6/6] 登录小米账号 → 测双击 → 测门禁 =="
