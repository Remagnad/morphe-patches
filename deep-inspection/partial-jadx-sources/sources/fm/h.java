package fm;

import android.content.Context;
import android.content.pm.PackageManager;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.WindowManager;
import com.samsung.android.lib.episode.EternalContract;
import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f11271a = "bnc_no_value";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public DisplayMetrics f11272b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f11273c = "en-US";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f11274d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f11275e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f11276f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Object f11277g = new Object();

    public final void a(Context context) {
        Display defaultDisplay;
        try {
            this.f11271a = ((TelephonyManager) context.getSystemService(EternalContract.DEVICE_TYPE_PHONE)).getNetworkOperatorName();
        } catch (Exception unused) {
        }
        if (TextUtils.isEmpty(this.f11271a)) {
            this.f11271a = "bnc_no_value";
        }
        WindowManager windowManager = (WindowManager) context.getSystemService("window");
        if (windowManager == null || (defaultDisplay = windowManager.getDefaultDisplay()) == null) {
            this.f11272b = null;
        } else {
            DisplayMetrics displayMetrics = new DisplayMetrics();
            this.f11272b = displayMetrics;
            defaultDisplay.getMetrics(displayMetrics);
        }
        if (context.getResources().getConfiguration().getLocales().get(0) != null) {
            this.f11273c = Locale.getDefault().toLanguageTag();
        } else {
            this.f11273c = "en-US";
        }
        this.f11274d = context.getPackageName();
        try {
            this.f11275e = context.getPackageManager().getPackageInfo(this.f11274d, 0).versionName;
        } catch (PackageManager.NameNotFoundException unused2) {
        }
        this.f11276f = System.currentTimeMillis();
    }
}
