# src/smali/ —— 手改 smali 真源

本目录的 smali 是**实际参与构建的源**（我们手改/新增的兼容层 smali）。`src/cn/syhx/tsmcompat/*.java` 是从成品 APK 用 jadx 反编译出的可读参考。

关键新增（本移植独有，非上游）：
- `NfcRoutePowerCompat.smali` + `$1..$4.smali` —— 门禁开门的核心（hook NativeNfcManager 四个 power getter，AID→0x39，desfire/clt/felica→0x3B）
- `NfcFeatureCompat*.smali`、`NfcSakCompat*.smali` —— 成果②(eSE 对外刷卡特征/SAK 尝试)
- `SeAccessCompat*.smali`、`OplusStartupCompat*.smali`、`SettingsCompat*.smali`、`WindowCompat*.smali` —— ColorOS 适配辅助

`PowerShortcutCompat*.smali` —— 成果①双击电源键。

构建时把它们放进 apktool 工程的 `smali/cn/syhx/tsmcompat/` 下即可。
