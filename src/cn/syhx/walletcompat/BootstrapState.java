package cn.syhx.walletcompat;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import de.robv.android.xposed.XposedBridge;

/** Author: 烁云辉霞. Root prepares this system-owned directory; no account or card data is stored. */
public final class BootstrapState {
    public static void recordReady(String modulePath) {
        try {
            MessageDigest sha = MessageDigest.getInstance("SHA-256");
            try (FileInputStream input = new FileInputStream(modulePath)) {
                byte[] buffer = new byte[65536];
                int count;
                while ((count = input.read(buffer)) > 0) sha.update(buffer, 0, count);
            }
            StringBuilder hex = new StringBuilder();
            for (byte value : sha.digest()) hex.append(String.format(java.util.Locale.ROOT, "%02x", value & 255));
            File state = new File("/data/system/syhx_lunaris_wallet");
            if (!state.exists()) state.mkdirs();
            File temporary = new File(state, "hook-ready.tmp");
            try (FileOutputStream output = new FileOutputStream(temporary)) {
                output.write((hex.toString() + "\n").getBytes(StandardCharsets.UTF_8));
                output.getFD().sync();
            }
            if (!temporary.renameTo(new File(state, "hook-ready"))) throw new java.io.IOException("State rename failed");
            XposedBridge.log("[SYHX-WalletBootstrap] System package hook ready");
        } catch (Throwable unavailable) {
            XposedBridge.log("[SYHX-WalletBootstrap] Readiness unavailable: " + unavailable.getClass().getName());
        }
    }
}
