package s5;

import android.content.ComponentName;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.util.Log;
import com.sec.android.app.launcher.plugins.PluginEnabler;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public final class d implements PluginEnabler {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22016a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SharedPreferences f22017b;

    public d(Context context, int i6) {
        Context contextCreatePackageContext;
        this.f22016a = i6;
        if (i6 == 1) {
            this.f22017b = context.getApplicationContext().getSharedPreferences("com.android.launcher3.device.prefs", 0);
            return;
        }
        try {
            AtomicBoolean atomicBoolean = t5.d.f22760a;
            try {
                contextCreatePackageContext = context.createPackageContext("com.google.android.gms", 3);
            } catch (PackageManager.NameNotFoundException unused) {
                contextCreatePackageContext = null;
            }
            this.f22017b = contextCreatePackageContext == null ? null : contextCreatePackageContext.getSharedPreferences("google_ads_flags", 0);
        } catch (Throwable th2) {
            Log.w("GmscoreFlag", "Error while getting SharedPreferences ", th2);
            this.f22017b = null;
        }
    }

    public static String b(ComponentName componentName) {
        return "PLUGIN_ENABLED_" + componentName.flattenToString();
    }

    public final boolean a(String str, boolean z2) {
        int i6 = this.f22016a;
        SharedPreferences sharedPreferences = this.f22017b;
        switch (i6) {
            case 0:
                if (sharedPreferences == null) {
                    return false;
                }
                try {
                    return sharedPreferences.getBoolean(str, false);
                } catch (Throwable th2) {
                    Log.w("GmscoreFlag", "Error while reading from SharedPreferences ", th2);
                    return false;
                }
            default:
                return sharedPreferences.getBoolean(str, z2);
        }
    }

    @Override // com.sec.android.app.launcher.plugins.PluginEnabler
    public final int getDisableReason(ComponentName componentName) {
        return !a(b(componentName), true) ? 1 : 0;
    }

    @Override // com.sec.android.app.launcher.plugins.PluginEnabler
    public final boolean isEnabled(ComponentName componentName) {
        return a(b(componentName), true);
    }

    @Override // com.sec.android.app.launcher.plugins.PluginEnabler
    public final void setDisabled(ComponentName componentName, int i6) {
        this.f22017b.edit().putBoolean(b(componentName), i6 == 0).apply();
    }

    @Override // com.sec.android.app.launcher.plugins.PluginEnabler
    public final void setEnabled(ComponentName componentName) {
        this.f22017b.edit().putBoolean(b(componentName), true).apply();
    }
}
