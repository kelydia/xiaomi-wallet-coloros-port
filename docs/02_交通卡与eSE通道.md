# 02 · 基础链路：账号 + eSE 通道 + 交通卡

> 目标：让小米钱包（`com.miui.tsmclient`）在 ColorOS 移植包上「能登录账号、能访问 eSE、能读交通卡并发卡、能换机迁移」。这是所有卡功能的地基。

涉及类：`SeAccessCompat`、`AccountVisibilityCompat`、`DeviceIdentityCompat`、`PinnedApk`、`TrustedCallerCompat`、`SystemPropertyCompat`、`OplusStartupCompat`、`WindowCompat`、`SettingsCompat`、`ConsentActivity`。

---

## 1. eSE 通道（第一道门槛）

### 1.1 现象
`dumpsys nfc` 的 `SECURE_ELEMENT_LIST` 里 `eSE1=[com.finshell.wallet]`，只允许 OPPO 钱包访问 eSE。小米钱包不在名单，OMAPI `openSession` 直接被拒，钱包里卡一片空白。

### 1.2 解决：`SeAccessCompat`
ColorOS 的 `com.android.se`（OPPO 魔改）用 `PermissionAdapter` 做访问控制。`SeAccessCompat` hook 这个判断，让小米钱包通过白名单校验。**注意本机 OPPO 分支的签名/逻辑与上游作者那台不一样，必须实测重写，不能照抄**。

### 1.3 生效标志
- `dumpsys nfc` 出现 `eSE1=[com.miui.tsmclient]`（或与 OPPO 钱包并列）。
- 小米钱包不再报 `PermissionAdapter deny`。

> 这一环当年踩坑极多（三版才生效），见 [docs/05](05_踩坑与工具速查.md) 的「SeAccessCompat 血泪史」。

---

## 2. 账号链路（让小米账号能在钱包里被看见）

### 2.1 现象
钱包里账号空 / 提示「账号状态异常」/ 登录后 tsmclient 看不到账号。

### 2.2 多层原因与修复

| 层 | 问题 | 修复 |
|---|---|---|
| `AccountVisibilityCompat` | ColorOS 把小米账号对第三方 App 隐藏 | hook `AccountManager` 可见性，`syncVisibilityNow()` 把 tsmclient 加进可见列表 |
| `PinnedApk` | 可见性同步第一步 `isTrustedTsmInstalled()` 返回 false 就 return（本机 tsmclient SHA-256 `a2c3a1d1…` 不在上游两个 pin 里） | 把 `isTrustedTsmInstalled` 顶部无条件 `return true` |
| `DeviceIdentityCompat` | 厂商 SDK `getImei` 抛 SecurityException → deviceId 空 → 服务端校验失败 | 用 `android_id`(SHA-256) 派生 fallback deviceId |
| `PinnedApk` / `TrustedCallerCompat` | 小米钱包对调用方 APK 的签名 pin 校验 + 跨包信任 | hook 放行 |

### 2.3 生效标志
```
dumpsys account       → Account visibility: 8920696 → com.miui.tsmclient, 1
logcat                → [SYHX-AccountVis] Xiaomi account already visible to com.miui.tsmclient ...
```

> **账号「设置→用户与账号→小米账号」入口打开是空白 SubSettings** 属于移植环境 Settings×账号 preference 渲染问题，**纯显示问题、不影响功能**（账号数据在 AccountManager 里正常，手拉 `AccountSettingsActivity` 能完整显示）。可忽略。

---

## 3. 交通卡：「非法参数」error_invalid_param

### 3.1 现象
进交通卡 / 门卡 → `CacheLoaderActivity` 显示「非法参数」+ 重试。

### 3.2 真根因
`com.miui.tsmclient` 声明了 `android.permission.READ_PHONE_STATE` 但**未授予** → `TelephonyManager.getImei(0)` 抛 `SecurityException` → deviceId 为空 → TSM 服务端校验失败返回 error code 1（= `error_invalid_param`，res 0x7f1103cf）。

定位方法：反编译看 `com/miui/tsmclient/model/x.smali` 的 `ErrorCode.a(Context,int)` switch：`1→error_invalid_param`、`5→error_login_account`、`7→error_auth_failed`、`0x16→error_not_support_nfc`。

### 3.3 两种修复
- **快速验证**：`pm grant com.miui.tsmclient android.permission.READ_PHONE_STATE` → 交通卡页「正在加载…」→ 显示真实卡（如 天府通 `6100010094034029`，余额 0.20）。
- **正式兜底**：`DeviceIdentityCompat` 用 `android_id` 派生 deviceId，**不依赖该权限**（可 revoke 权限照常工作）。
  - `fallbackDeviceId(Context)`：读 `Settings$Secure "android_id"` → SHA-256 → 取前 15 字节 → 每字节 `&0xff` 后 `%10` → 拼 15 位数字串。
  - 本机 `android_id = 93a9cd3064d2ec93`。
  - **smali 硬限制**：`fallback` 代码必须放在 `:try_end_0` 之外；不能从 try 块外跳回 try 块内（否则 VerifyError）。
  - `.line 38c` 非法（`.line` 只接受整数），用注释代替。

---

## 4. 交通卡换机迁移
在账号 + eSE + 设备身份都正常后，「换机迁移」可从旧设备把已开的交通卡迁到本机，实测迁移成功（京津冀等）。前提仍是 eSE 通道和账号可见性到位。

---

## 5. 补丁包与构建
- 早期两个补丁包（eSE 补丁 + 账号/设备身份补丁）后来**合并进统一模块** `cn.syhx.lunariswalletcompat`，对应本项目 `apk/compat_A1_only.apk`（含成果⓪+①）。
- 构建：apktool 编译 smali → uber-apk-signer 用 **debug key**（与已装同签名才能 `pm install -r` 覆盖）。

---

## 6. 本节小结（可复用的结论）
1. **eSE 白名单**（OMAPI 层）和 **NXP 路由层**是两道独立门槛，交通卡只需前者（App↔eSE 读写），门禁还额外需要后者（eSE→读头卡模拟广播）。这是理解成果②③的关键背景。
2. 设备身份用 `android_id` 派生最稳，不依赖电话权限。
3. `PinnedApk` 无条件信任是绕闭源 pin 校验的通用手法（自用设备可接受，商用勿学）。
