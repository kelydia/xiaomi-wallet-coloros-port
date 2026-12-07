# 小米卡包（小米钱包 NFC）移植到 ColorOS 15 移植包 —— 完整经验与兼容层

> ⚠️ **克隆须知（本仓库的 APK 使用 Git LFS 管理，必须装 LFS 才能拉到真实文件）**
>
> APK 体积大（如 `app/MiPayWallet_*.apk` 99.6MB），已用 Git LFS 存储。**不装 Git LFS 直接 clone，`apk/` 与 `app/` 里的 `.apk` 只会得到几 KB 的指针文件，装不了。** 正确做法：
>
> ```bash
> git lfs install           # 一次性，装好本机 git-lfs 钩子
> git clone https://github.com/kelydia/xiaomi-wallet-coloros-port.git
> # 若已经 clone 过（忘了装 lfs），进入仓库补拉：
> git lfs pull
> ```
>
> 验证是否拉全：`git lfs ls-files` 每个文件前面是 `*`（已拉取）而非 `-`（未拉取）；或直接看 `apk/*.apk` 文件大小是否几十 MB。

> 在「小米 vendor + ColorOS system」混合移植 ROM 上，把小米钱包的**交通卡 / 门禁卡 / 双击电源键唤起刷卡**整套 NFC 卡包能力跑通，并沉淀为一个可复用的 Xposed 兼容层模块。
>
> **兼容层模块名称：`小米钱包ColorOS移植适配`（专为 ColorOS 15 设计）** —— 模块描述："作者：kelydia。让小米钱包（交通卡/门禁卡/双击电源刷卡）在 ColorOS 15 上正常工作的兼容层：账号可见性、eSE 通道、双击电源唤起刷卡页、NFC 卡模拟路由修复。"
>
> 目标机型参考：**Redmi Note 12 Turbo（`marble` / PHK110）**，**ColorOS 15** 移植包（Android 15 / SDK 35），root = SukiSU / KernelSU(LKM)，LSPosed 2.2.1(`7930`)，NXP SN100 NFC + eSE。

---

## 这个项目解决什么问题

小米钱包（`com.miui.tsmclient`）是为 **MIUI/HyperOS** 设计的闭源组件。它的 NFC 卡包功能深度依赖小米自家系统里的若干私有接口、属性、账号可见性、eSE 访问白名单、以及一套「双击电源→刷卡」的系统级 hook。

直接把它装进 **ColorOS 移植包**，会遇到一连串「App 能装能开，但功能一个个不对」的问题：

| 症状 | 根因（一句话） | 解决成果 |
|---|---|---|
| 打开小米账号崩溃 / 空白 | 厂商 SDK 依赖 `CloudServiceDepend`/`FindDeviceDepend` 返回 null；`PinnedApk` 信任判断恒 false；账号可见性被 ColorOS 藏起来 | 成果 ⓪ 账号链路 |
| 钱包能开、卡列表空、eSE 访问被拒 | OMAPI 访问 eSE 白名单不含小米钱包；`PermissionAdapter` 拒访问 | 成果 ⓪ eSE 通道 |
| 交通卡（如天府通/京津冀）读不出、迁移失败 | 设备身份/属性校验不过、`READ_PHONE_STATE` 权限、eSE 路由探测标志 | 成果 ⓪ 交通卡 |
| 双击电源键不能唤起刷卡页 | ColorOS 的电源键长按/双击走的是 `OplusWalletController`，不是小米那套 | 成果 ① 双击电源 |
| 门禁卡「嘀嘀响但不开门」 | ColorOS 监听路由 power 位初始化成 0（仅亮屏路由到 eSE），卡呈现成 MIFARE Plus(SAK 0x20) 而非 Classic(0x08) | 成果 ② eSE 对外刷卡 + 成果 ③ 路由 power hook |

**核心思路**：不改系统只读分区、不硬编码、不动 OPPO 钱包数据，全部用 **LSPosed Xposed hook** 在运行时把 ColorOS 缺的那一环补回 MIUI/AOSP 原生行为。

---

## 三大成果（均已真机验证）

### ⓪ 基础链路：账号 + eSE 通道 + 交通卡
- `AccountVisibilityCompat`：让 `AccountManager` 能看见小米账号（绕过 ColorOS 可见性限制）。
- `DeviceIdentityCompat`：为厂商 SDK 提供稳定设备 ID（`android_id` SHA-256 兜底），绕过依赖为 null。
- `PinnedApk` / `TrustedCallerCompat`：修复跨包信任与签名校验（小米钱包对调用方 APK 的 pin 校验）。
- `SeAccessCompat`：放行小米钱包对 eSE 的 OMAPI 访问（`PermissionAdapter`）。
- `SystemPropertyCompat`：拦截对小米私有 `ro.*` 属性的读取，喂回期望值。
- `OplusStartupCompat` / `WindowCompat` / `SettingsCompat` / `ConsentActivity`：启动、窗口、设置项、用户同意页等辅助适配。
- 结果：**小米账号可登录、钱包可开、交通卡可读可迁移**（详见 [docs/02_交通卡与eSE通道.md](docs/02_交通卡与eSE通道.md)）。

### ① 双击电源键唤起刷卡页 ✅
- `PowerShortcutCompat`：hook `com.android.server.policy.OplusWalletController.startWallet`，双击电源键直接拉起 `com.miui.tsmclient/.ui.quick.DoubleClickActivity` 刷卡页。
- 依赖开关文件 `/data/oplus/os/walletdata`（`supportQuickStart=true`）。
- 结果：**亮屏/锁屏双击均能唤起刷卡页，单击息屏无回归**（详见 [docs/03_双击电源键.md](docs/03_双击电源键.md)）。

### ② + ③ 门禁卡刷开闸机 ✅
- 成果② `NfcFeatureCompat` / `NfcSakCompat`：补 eSE 卡模拟对外路由能力（让 eSE 里的卡能被读头读到）。
- 成果③ `NfcRoutePowerCompat`（**本项目最关键的突破**）：hook `NativeNfcManager` 四个 native power-state getter，强制返回 `0x39/0x3B`，使监听路由覆盖锁屏/灭屏，卡以 **MIFARE Classic（SAK 0x08）** 呈现，最终**刷开闸机**。
- 结果：模拟卡从 `MIFARE Plus(SAK 0x20)` 变为 `MIFARE Classic 1k(SAK 0x08)`，UID 对齐实体卡，**实贴闸机开门成功**（详见 [docs/04_门禁刷卡攻坚.md](docs/04_门禁刷卡攻坚.md)）。

---

## 关键发现：门禁为什么不开门（本项目最有价值的结论）

> **不是 SAK 设错了，而是「卡模拟监听路由的 power 位」没覆盖锁屏/灭屏。**

门禁读头是多协议（MIFARE Classic / FeliCa / ISO-DEP 都认）。原生 HyperOS 能刷门的配置，是从固件 `sn100u_nfcon.pnscr` 里解出来的这段 NCI `RF_SET_LISTEN_MODE_ROUTING`：

```
通配AID(*) → eSE (power 0x39)      // 任何 AID 都路由到 eSE
ISO-DEP    → eSE (power 0x3B)
TECH A/B/F → eSE (power 0x3B)
```

power 位含义（NXP SN100U）：`bit0` 亮屏 / `bit3` 锁屏未解锁 / `bit4` 亮屏锁定 / `bit5` 灭屏锁定。`0x39 = 亮屏|锁屏|灭屏锁定`，即**任何状态都路由到 eSE**。

而 ColorOS 移植包初始化时把这四条路由的 **power 位写成 0**（只有亮屏才把卡路由到 eSE）。手机锁屏在口袋里贴门禁 → 读头去 eSE 找不到卡 → 嘀嘀响不开门。

**为什么纯改 `NfcServiceVendorPrefs.xml` 无效**：`com.android.nfc` 初始化时会把路由 pref 重置回 `256`（power=0）。必须在 **native getter 层** hook，从源头改 power。

修复后 `dumpsys nfc` 路由表与原生 HyperOS 黄金配置**逐项一致**：
```
Empty_AID        → eSE  0x39  Prefix     ← 通配AID→eSE
PROTOCOL_ISO_DEP → eSE  0x3B             ← ISO-DEP→eSE
TECHNOLOGY_A/B/F → eSE  0x3B             ← 技术A/B/F→eSE
```
实测：一加15 NFC Tools 读本机模拟卡 = `MIFARE Classic 1k / SAK 0x08 / NfcA / UID 25:77:C7:D0`（与实体卡一致），**贴门禁开门成功**。

---

## 目录结构

```
xiaomi-wallet-coloros-port/
├── README.md                  ← 你在这里
├── docs/
│   ├── 01_环境与整体方案.md      ← 设备/ROM/框架、总体思路、模块注入架构
│   ├── 02_交通卡与eSE通道.md     ← 账号/设备ID/OMAPI/eSE/交通卡
│   ├── 03_双击电源键.md          ← 成果①：OplusWalletController hook
│   ├── 04_门禁刷卡攻坚.md        ← 成果②③：路由逆向 + power hook（重点）
│   ├── 05_踩坑与工具速查.md       ← LSPosed/erofs/adb/构建/reboot 全部教训
│   ├── 06_交接流程与验证清单.md   ← 装/回退/验证步骤
│   └── 07_新手机安装使用教程(用户版).md  ← ★普通用户点按安装（不用电脑/adb）+ 分步教程 + 常见问题
├── src/
│   ├── cn/syhx/tsmcompat/*.java  ← 兼容层源码（jadx 反编译整理，16 个类）
│   ├── cn/syhx/walletcompat/     ← BootstrapState
│   ├── smali/cn/syhx/tsmcompat/  ← 手改 smali（NfcRoutePowerCompat 等真源）
│   └── AndroidManifest.xml
├── scripts/
│   ├── build/                    ← 生成/修补 smali 的脚本
│   └── device/                   ← 设备侧安装/抓日志/验路由脚本
├── apk/
│   ├── compat_A1_only.apk        ← 成果⓪+①（双击）
│   ├── compat_A1-A2_only.apk     ← 成果⓪+①+②（对外刷卡，SAK 仍 0x20）
│   ├── compat_full_A1-A2-A3.apk  ← 成果⓪+①+②+③【推荐/完整】
│   └── pinhelper_xiaomiaccount_shortcut.apk  ← 小米账号桌面图标（可选）
├── app/                          ← 新设备部署所需的小米 App（官方签名）
│   ├── MIUIXiaomiAccount.apk                        com.xiaomi.account
│   ├── MITSMClient_26.10.09.4.f.apk                 com.miui.tsmclient
│   └── MiPayWallet_6.114.0.5756.2747.apk            com.mipay.wallet
├── scripts/
│   ├── deploy.sh                 ← 新设备一键部署脚本（电脑侧 bash 运行）
│   ├── build/                    ← 生成/修补 smali 的脚本
│   └── device/                   ← 设备侧安装/抓日志/验路由脚本
└── evidence/
    └── swipe_capture_*.txt       ← 成功刷卡时的完整 logcat 留档
```

---

## 📱 普通用户安装（点按版，不用电脑/不用 adb）

![小米钱包新手机安装流程](docs/安装流程图.png)

一句话流程：**装 3 个小米 App → 装兼容层模块 → LSPosed 里启用模块并勾 6 个作用域 → 重启解锁 → 登录小米账号 → 用起来**。
完整图文步骤与常见疑问见 **[docs/07_新手机安装使用教程(用户版).md](docs/07_新手机安装使用教程(用户版).md)**。

> 常见疑问速答：① 3 个小米 App **无需**固化成系统应用，普通安装即可；② 只刷卡不用重启，**改过配置**才需重启后复测一次；③ 墓碑模块 noactive 与钱包不冲突，可正常开启。

### 📌 关于兼容层模块的名称与描述（说明：**专为 ColorOS 15**）

在 LSPosed 管理器「模块」页，本兼容层显示为：

| 项 | 内容 |
|---|---|
| **模块名称** | 小米钱包ColorOS移植适配 |
| **模块描述** | 作者：kelydia。让小米钱包（交通卡/门禁卡/双击电源刷卡）在 **ColorOS 15** 上正常工作的兼容层：账号可见性、eSE 通道、双击电源唤起刷卡页、NFC 卡模拟路由修复。 |

> ⚠️ **适用范围：本模块专为 ColorOS 15（Android 15 / SDK 35）的移植包设计。** 它 hook 的是 ColorOS 15 私有类（`OplusWalletController`、`com.oplus.nfc.feature.NfcFeatureManager`、`VendorNfcService`/`NxpNfcService` 等）。**在其它 ColorOS 版本（如 ColorOS 14/16）或非 ColorOS 系统（原生 MIUI/HyperOS/AOSP）上不保证生效**，class 名或方法签名变化会导致 hook 失效，需按对应版本重新适配。
>
> 名称/描述定义在模块 APK 的 `AndroidManifest.xml`：`android:label` 与 `meta-data xposeddescription`，源码见 [`src/AndroidManifest.xml`](src/AndroidManifest.xml)。

---

## 快速上手（给后来者 · 开发者/排错）

> 前提：ColorOS 移植包已 root、已装 **LSPosed**（本参考环境 2.2.1 / `7930`），确认 LSPosed 框架本身正常（其它模块能注入）。

1. **装模块 APK**（推荐完整版，含全部成果）：
   ```bash
   adb push apk/compat_full_A1-A2-A3.apk /data/local/tmp/compat.apk
   adb shell su -c "pm install -r /data/local/tmp/compat.apk"
   adb shell pm path cn.syhx.lunariswalletcompat   # 记下返回的 base.apk 路径
   ```
2. **配置 LSPosed**：模块作用域（scope）必须包含：
   ```
   android
   com.android.se
   com.android.nfc      ← 成果③ 必需
   com.miui.tsmclient
   com.xiaomi.account
   system               ← 成果① 双击必需（hook 在 system_server）
   ```
   并保证模块 `enabled=1`、db 里 `apk_path` 指向**本次安装的真实路径**（重装会变路径，必须同步，见 [docs/05](docs/05_踩坑与工具速查.md)）。
3. **关键开关**：
   ```bash
   adb shell su -c 'settings put global nfc_multise_active "Embedded SE"'
   adb shell su -c 'mkdir -p /data/oplus/os; echo supportQuickStart=true > /data/oplus/os/walletdata; chmod 644 /data/oplus/os/walletdata; chown system:system /data/oplus/os/walletdata'
   ```
4. **重启，解锁屏幕后再用**（BFU 未解锁前所有第三方 App 都起不来，这不是 bug）。
5. **验证**：见 [docs/06_交接流程与验证清单.md](docs/06_交接流程与验证清单.md)。核心验证点：`dumpsys nfc` 路由表出现 `Empty_AID → 0xC0 0x39`；一加15 读模拟卡为 MIFARE Classic / SAK 0x08；贴闸机开门。

回退：用 `apk/compat_A1_only.apk` 覆盖（回到双击版、无对外刷卡/power hook），或参见 docs/05 完整回退步骤。

---

## 免责声明

- 本项目只针对「小米 vendor + ColorOS system」这一特定移植组合做**运行时兼容 hook**，不修改任何系统分区。
- 涉及 NFC / eSE / 安全芯片的改动有风险，**仅供技术研究与自用设备**；请自行备份，操作前确认能回退。
- 文中所有属性、路由、power 位等结论均来自对本机固件与运行时的逆向分析，不同 ROM/芯片版本可能不同，**请以自己设备的实测为准**。

## 参考与致谢

- 上游 Xposed 模块脚手架：[shuoYun114/lunaris-aosp-mi-wallet](https://github.com/shuoYun114/lunaris-aosp-mi-wallet)（面向 Lunaris AOSP Android16 的账号/eSE 通道适配；本项目复用其上半段思路，**门禁对外的 power hook 为本项目新增**）。
- NXP SN100U NCI 规范、MIFARE Classic/Plus、OMAPI(eSE)、ISO 7816 等均为公开标准。

## License

MIT（脚本与文档）。模块 APK 仅供个人技术研究。
