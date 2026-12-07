# scripts/

## build/ —— 构建期脚本

| 脚本 | 说明 |
|---|---|
| `mk_inner_powercompat.py` | 生成 `NfcRoutePowerCompat$1..$4.smali`（4 个返回常量的 XC_MethodReplacement 内部类，AID→0x39，desfire/clt/felica→0x3B） |
| `fix_hook_varargs.py` | 把 `hookPowerGetter` 改写为 varargs `findAndHookMethod(...,Object[])` 形式（规避本机 LSPosed 无 4 参重载的 NoSuchMethodError） |

构建总流程（在纯 ASCII 路径下）：
```
apktool d <apk> -o workdir           # 反编译
# 编辑 smali（含 NfcRoutePowerCompat）
apktool b workdir -o unsigned.apk    # 编译
java -jar uber-apk-signer.jar -a unsigned.apk   # 签名（debug key）
```

## device/ —— 设备侧脚本（adb push 到 /data/local/tmp 后 `su -c 'sh ...'`）

| 脚本 | 说明 |
|---|---|
| `push_lsposed_db.sh` | 安全覆盖 LSPosed `modules_config.db`：STOP lspd → nsenter cp → 删 -wal/-shm → chmod600 chown root:root → CONT |
| `nfc_reinject.sh` | `kill -9 com.android.nfc` 触发 LSPosed 重注入，抓 hook 与 computeAndSetRoutingParameters 日志 |
| `nfc_verify_route.sh` | 切 NFC 触发重算路由，打印 computeAndSetRoutingParameters / prefs / dumpRoutingTable |
| `swipe_capture.sh` | 一次抓全：NFC 状态、路由表、prefs、SHYX 日志、NXP/HAL/APDU 全链路 logcat |

> Windows PowerShell 下不要用 `adb a; adb b` 串命令（会被解析坏）；多命令写进 .sh 在设备侧跑。
