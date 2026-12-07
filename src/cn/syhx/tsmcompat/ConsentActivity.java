package cn.syhx.tsmcompat;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;

/* loaded from: classes.dex */
public final class ConsentActivity extends Activity {
    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setResult(0);
        try {
            String callingPackage = getCallingPackage();
            String str = getPackageManager().getApplicationInfo("com.miui.tsmclient", 0).sourceDir;
            if (!"com.miui.tsmclient".equals(callingPackage)) {
                Log.w("SYHX-Consent", "拒绝未受信任的调用方: caller=" + callingPackage);
                finish();
                return;
            }
            if (!PinnedApk.matches(new File(str))) {
            }
            setTitle("智能卡使用确认");
            Intent intent = getIntent();
            LinearLayout linearLayout = new LinearLayout(this);
            boolean z = true;
            linearLayout.setOrientation(1);
            linearLayout.setFitsSystemWindows(true);
            linearLayout.setPadding(dp(24), dp(16), dp(24), dp(16));
            ScrollView scrollView = new ScrollView(this);
            scrollView.setFillViewport(true);
            LinearLayout linearLayout2 = new LinearLayout(this);
            linearLayout2.setOrientation(1);
            scrollView.addView(linearLayout2);
            linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
            TextView text = text("使用智能卡前，请阅读", 22);
            text.setTypeface(null, 1);
            linearLayout2.addView(text);
            TextView text2 = text(intent.getStringExtra("all_purpose"), 16);
            text2.setPadding(0, dp(16), 0, dp(8));
            linearLayout2.addView(text2);
            addDescriptions(linearLayout2, intent.getStringArrayExtra("runtime_perm_desc"));
            addDescriptions(linearLayout2, intent.getStringArrayExtra("optional_perm_desc"));
            linearLayout2.addView(text("系统权限由 Android 单独管理，请按后续系统提示选择。", 14));
            String stringExtra = intent.getStringExtra("privacy_policy");
            String stringExtra2 = intent.getStringExtra("user_agreement");
            addLink(linearLayout2, "查看智能卡隐私政策", stringExtra);
            addLink(linearLayout2, "查看智能卡用户协议", stringExtra2);
            TextView text3 = text("兼容组件作者：烁云辉霞", 14);
            text3.setPadding(0, dp(16), 0, dp(16));
            linearLayout2.addView(text3);
            LinearLayout linearLayout3 = new LinearLayout(this);
            linearLayout3.setPadding(0, dp(16), 0, 0);
            Button button = button("不同意并退出");
            button.setOnClickListener(new View.OnClickListener() { // from class: cn.syhx.tsmcompat.ConsentActivity$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ConsentActivity.this.m1lambda$onCreate$0$cnsyhxtsmcompatConsentActivity(view);
                }
            });
            Button button2 = button("阅读并同意");
            if (!validLink(stringExtra) || !validLink(stringExtra2)) {
                z = false;
            }
            button2.setEnabled(z);
            button2.setOnClickListener(new View.OnClickListener() { // from class: cn.syhx.tsmcompat.ConsentActivity$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ConsentActivity.this.m2lambda$onCreate$1$cnsyhxtsmcompatConsentActivity(view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams.setMargins(0, 0, dp(8), 0);
            linearLayout3.addView(button, layoutParams);
            linearLayout3.addView(button2, new LinearLayout.LayoutParams(0, -2, 1.0f));
            linearLayout.addView(linearLayout3);
            if (!button2.isEnabled()) {
                linearLayout2.addView(text("应用未提供有效的协议链接，暂无法继续。", 16));
            }
            setContentView(linearLayout);
        } catch (Exception e) {
            Log.w("SYHX-Consent", "校验调用方失败: " + e.getClass().getName());
            finish();
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$onCreate$0$cn-syhx-tsmcompat-ConsentActivity, reason: not valid java name */
    public /* synthetic */ void m1lambda$onCreate$0$cnsyhxtsmcompatConsentActivity(View view) {
        finish();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$onCreate$1$cn-syhx-tsmcompat-ConsentActivity, reason: not valid java name */
    public /* synthetic */ void m2lambda$onCreate$1$cnsyhxtsmcompatConsentActivity(View view) {
        setResult(1);
        finish();
    }

    private void addDescriptions(LinearLayout linearLayout, String[] strArr) {
        if (strArr == null) {
            return;
        }
        for (String str : strArr) {
            if (str != null && !str.isEmpty()) {
                TextView text = text(str, 16);
                text.setPadding(0, dp(8), 0, dp(8));
                linearLayout.addView(text);
            }
        }
    }

    private void addLink(LinearLayout linearLayout, String str, final String str2) {
        Button button = button(str);
        button.setEnabled(validLink(str2));
        button.setOnClickListener(new View.OnClickListener() { // from class: cn.syhx.tsmcompat.ConsentActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ConsentActivity.this.m0lambda$addLink$2$cnsyhxtsmcompatConsentActivity(str2, view);
            }
        });
        linearLayout.addView(button, new LinearLayout.LayoutParams(-1, -2));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$addLink$2$cn-syhx-tsmcompat-ConsentActivity, reason: not valid java name */
    public /* synthetic */ void m0lambda$addLink$2$cnsyhxtsmcompatConsentActivity(String str, View view) {
        try {
            startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)));
        } catch (ActivityNotFoundException e) {
            Toast.makeText(this, "当前没有可打开链接的浏览器", 1).show();
        }
    }

    private boolean validLink(String str) {
        if (str == null) {
            return false;
        }
        Uri parse = Uri.parse(str);
        String host = parse.getHost();
        if (!"https".equals(parse.getScheme()) || host == null) {
            return false;
        }
        return host.equals("mi.com") || host.endsWith(".mi.com") || host.equals("miui.com") || host.endsWith(".miui.com") || host.equals("xiaomi.com") || host.endsWith(".xiaomi.com");
    }

    private TextView text(String str, int i) {
        TextView textView = new TextView(this);
        if (str == null) {
            str = "";
        }
        textView.setText(str);
        textView.setTextSize(i);
        textView.setLineSpacing(0.0f, 1.4f);
        textView.setTextIsSelectable(true);
        return textView;
    }

    private Button button(String str) {
        Button button = new Button(this);
        button.setText(str);
        button.setTextSize(16.0f);
        button.setAllCaps(false);
        button.setMinHeight(dp(48));
        return button;
    }

    private int dp(int i) {
        return Math.round(i * getResources().getDisplayMetrics().density);
    }
}
