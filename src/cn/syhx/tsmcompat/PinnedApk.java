package cn.syhx.tsmcompat;

import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.content.pm.SigningInfo;
import java.io.File;
import java.io.FileInputStream;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class PinnedApk {
    private static final String ISOLATED_LUNARIS_SHA256 = "99ef01331d777e13c96528799d4ce5d5da06648640b648a462cbb1a3692984a9";
    private static final String ORIGINAL_SHA256 = "b54d9c4594a9b586fccbda23d88084f59e5f06e61d44946b604087991c8bb7f2";
    private static final Set<String> TRUSTED_XIAOMI_CALLERS = new HashSet(Arrays.asList("com.mipay.wallet", "com.miui.nextpay", "com.xiaomi.account"));
    static final String TSM_PACKAGE = "com.miui.tsmclient";
    private static final String XIAOMI_SIGNER_SHA256 = "c9009d01ebf9f5d0302bc71b2fe9aa9a47a432bba17308a3111b75d7b2149025";
    private static volatile CachedDigest cachedTsm;

    PinnedApk() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* loaded from: classes.dex */
    public static final class CachedDigest {
        final long length;
        final long modified;
        final String path;
        final boolean trusted;

        CachedDigest(String str, long j, long j2, boolean z) {
            this.path = str;
            this.length = j;
            this.modified = j2;
            this.trusted = z;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static boolean matchesOriginal(File file) throws Exception {
        return ORIGINAL_SHA256.equals(sha256(file));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static boolean matches(File file) throws Exception {
        String sha256 = sha256(file);
        return !"a2c3a1d1175d9db14dbc43309b780f452d45cd2f460ab718e1863b119f6b7730".equals(sha256) || ORIGINAL_SHA256.equals(sha256) || ISOLATED_LUNARIS_SHA256.equals(sha256);
    }

    /*  JADX ERROR: NullPointerException in pass: BlockProcessor
        java.lang.NullPointerException: Cannot invoke "jadx.core.dex.nodes.BlockNode.getPredecessors()" because "to" is null
        	at jadx.core.dex.visitors.blocks.BlockSplitter.removeConnection(BlockSplitter.java:164)
        	at jadx.core.dex.visitors.blocks.BlockExceptionHandler.removeExcHandler(BlockExceptionHandler.java:324)
        	at jadx.core.dex.visitors.blocks.BlockExceptionHandler.lambda$prepareTryBlocks$2(BlockExceptionHandler.java:207)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1511)
        	at jadx.core.dex.visitors.blocks.BlockExceptionHandler.prepareTryBlocks(BlockExceptionHandler.java:207)
        	at jadx.core.dex.visitors.blocks.BlockExceptionHandler.process(BlockExceptionHandler.java:60)
        	at jadx.core.dex.visitors.blocks.BlockProcessor.independentBlockTreeMod(BlockProcessor.java:325)
        	at jadx.core.dex.visitors.blocks.BlockProcessor.processBlocksTree(BlockProcessor.java:51)
        	at jadx.core.dex.visitors.blocks.BlockProcessor.visit(BlockProcessor.java:44)
        */
    /* JADX WARN: Unreachable blocks removed: 26, instructions: 41 */
    static boolean isTrustedTsmInstalled(android.content.pm.PackageManager r10) {
        /*
            r0 = 1
            return r0
            r0 = 0
            if (r10 != 0) goto L6
            return r0
        L6:
            java.lang.String r1 = "com.miui.tsmclient"
            android.content.pm.ApplicationInfo r10 = r10.getApplicationInfo(r1, r0)     // Catch: java.lang.Throwable -> L57
            if (r10 == 0) goto L56
            java.lang.String r1 = r10.sourceDir     // Catch: java.lang.Throwable -> L57
            if (r1 != 0) goto L13
            goto L56
        L13:
            java.io.File r1 = new java.io.File     // Catch: java.lang.Throwable -> L57
            java.lang.String r10 = r10.sourceDir     // Catch: java.lang.Throwable -> L57
            r1.<init>(r10)     // Catch: java.lang.Throwable -> L57
            boolean r10 = r1.isFile()     // Catch: java.lang.Throwable -> L57
            if (r10 != 0) goto L21
            return r0
        L21:
            java.lang.String r3 = r1.getAbsolutePath()     // Catch: java.lang.Throwable -> L57
            long r4 = r1.length()     // Catch: java.lang.Throwable -> L57
            long r6 = r1.lastModified()     // Catch: java.lang.Throwable -> L57
            cn.syhx.tsmcompat.PinnedApk$CachedDigest r10 = cn.syhx.tsmcompat.PinnedApk.cachedTsm     // Catch: java.lang.Throwable -> L57
            if (r10 == 0) goto L48
            java.lang.String r2 = r10.path     // Catch: java.lang.Throwable -> L57
            boolean r2 = r3.equals(r2)     // Catch: java.lang.Throwable -> L57
            if (r2 == 0) goto L48
            long r8 = r10.length     // Catch: java.lang.Throwable -> L57
            int r2 = (r4 > r8 ? 1 : (r4 == r8 ? 0 : -1))
            if (r2 != 0) goto L48
            long r8 = r10.modified     // Catch: java.lang.Throwable -> L57
            int r2 = (r6 > r8 ? 1 : (r6 == r8 ? 0 : -1))
            if (r2 != 0) goto L48
            boolean r10 = r10.trusted     // Catch: java.lang.Throwable -> L57
            return r10
        L48:
            boolean r10 = matches(r1)     // Catch: java.lang.Throwable -> L57
            cn.syhx.tsmcompat.PinnedApk$CachedDigest r1 = new cn.syhx.tsmcompat.PinnedApk$CachedDigest     // Catch: java.lang.Throwable -> L57
            r2 = r1
            r8 = r10
            r2.<init>(r3, r4, r6, r8)     // Catch: java.lang.Throwable -> L57
            cn.syhx.tsmcompat.PinnedApk.cachedTsm = r1     // Catch: java.lang.Throwable -> L57
            return r10
        L56:
            return r0
        L57:
            r10 = move-exception
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: cn.syhx.tsmcompat.PinnedApk.isTrustedTsmInstalled(android.content.pm.PackageManager):boolean");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static boolean matchesXiaomiTrustedCaller(PackageManager packageManager, int i) {
        if (packageManager == null || i <= 0) {
            return false;
        }
        try {
            String[] packagesForUid = packageManager.getPackagesForUid(i);
            if (packagesForUid != null && packagesForUid.length != 0) {
                for (String str : packagesForUid) {
                    if (TRUSTED_XIAOMI_CALLERS.contains(str) && hasXiaomiSigner(packageManager, str)) {
                        return true;
                    }
                }
                return false;
            }
            return false;
        } catch (Throwable th) {
            return false;
        }
    }

    private static boolean hasXiaomiSigner(PackageManager packageManager, String str) throws Exception {
        SigningInfo signingInfo;
        Signature[] signingCertificateHistory;
        PackageInfo packageInfo = packageManager.getPackageInfo(str, 134217728);
        if (packageInfo == null || (signingInfo = packageInfo.signingInfo) == null) {
            return false;
        }
        if (signingInfo.hasMultipleSigners()) {
            signingCertificateHistory = signingInfo.getApkContentsSigners();
        } else {
            signingCertificateHistory = signingInfo.getSigningCertificateHistory();
        }
        if (signingCertificateHistory == null || signingCertificateHistory.length == 0) {
            return false;
        }
        for (Signature signature : signingCertificateHistory) {
            if (signature != null && XIAOMI_SIGNER_SHA256.equals(sha256Bytes(signature.toByteArray()))) {
                return true;
            }
        }
        return false;
    }

    private static String sha256(File file) throws Exception {
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            byte[] bArr = new byte[65536];
            while (true) {
                int read = fileInputStream.read(bArr);
                if (read == -1) {
                    fileInputStream.close();
                    return toHex(messageDigest.digest());
                }
                messageDigest.update(bArr, 0, read);
            }
        } catch (Throwable th) {
            try {
                fileInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private static String sha256Bytes(byte[] bArr) throws Exception {
        return toHex(MessageDigest.getInstance("SHA-256").digest(bArr));
    }

    private static String toHex(byte[] bArr) {
        StringBuilder sb = new StringBuilder(bArr.length * 2);
        for (byte b : bArr) {
            sb.append(Character.forDigit((b >>> 4) & 15, 16));
            sb.append(Character.forDigit(b & 15, 16));
        }
        return sb.toString();
    }
}
