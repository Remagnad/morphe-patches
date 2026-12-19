package hk;

import android.content.Context;
import android.provider.Settings;
import android.view.accessibility.AccessibilityManager;
import com.samsung.android.util.SemLog;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static volatile a f13842e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public AccessibilityManager f13843a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f13844b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f13845c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Context f13846d;

    public a(Context context) {
        this.f13846d = context;
        AccessibilityManager accessibilityManager = (AccessibilityManager) context.getSystemService("accessibility");
        this.f13843a = accessibilityManager;
        this.f13844b = hi.a.Q0(accessibilityManager);
        String string = Settings.Secure.getString(context.getContentResolver(), "enabled_accessibility_services");
        this.f13845c = string != null && string.contains("com.samsung.accessibility.universalswitch.UniversalSwitchService");
        SemLog.i("Edge.AccessibilityUtils", "AccessibilityUtils instance create!!");
    }

    public static a a(Context context) {
        if (f13842e == null) {
            synchronized (a.class) {
                if (f13842e == null) {
                    f13842e = new a(context.getApplicationContext());
                }
            }
        }
        return f13842e;
    }
}
