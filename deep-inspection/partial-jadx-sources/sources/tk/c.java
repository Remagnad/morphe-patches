package tk;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.util.Log;
import com.honeyspace.common.stub.ExtukManager;
import com.honeyspace.common.stub.SamsungAccountManager;
import com.samsung.app.honeyspace.edge.settings.CheckForUpdateProvider;
import hk.z;
import java.net.HttpURLConnection;

/* JADX INFO: loaded from: classes2.dex */
public final class c {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final boolean f23265j = hi.a.P0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f23266a;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public a f23272g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public a f23273h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public HttpURLConnection f23274i;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public z f23267b = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public b f23270e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f23271f = -1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public SamsungAccountManager f23268c = new SamsungAccountManager();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ExtukManager f23269d = new ExtukManager();

    public c(Context context) {
        this.f23266a = context;
    }

    public static int d(Context context) {
        Bundle bundleCall = context.getContentResolver().call(CheckForUpdateProvider.f8062e, "getRestoredVersionCode", (String) null, (Bundle) null);
        if (bundleCall != null) {
            return bundleCall.getInt("version");
        }
        return 0;
    }

    public static void i(Context context, int i6) {
        Intent intent = new Intent("com.sec.intent.action.BADGE_COUNT_UPDATE");
        intent.putExtra("badge_count", i6);
        intent.putExtra("badge_count_package_name", "com.samsung.app.honeyspace.edge.settings");
        intent.putExtra("badge_count_class_name", "com.samsung.app.honeyspace.edge.settings.checkUpdate");
        Log.i("Edge.CheckForUpdates", "setSettingBadgeCount badge: " + i6);
        context.sendBroadcast(intent);
        context.sendBroadcast(new Intent("com.samsung.settings.SETTINGS_BADGE_COUNT_UPDATE"));
    }

    public final void a() {
        if (this.f23267b != null) {
            Log.i("Edge.CheckForUpdates", "mUpdateTask try to be canceled. OnPause ");
            this.f23267b.cancel(true);
            this.f23267b = null;
            b bVar = this.f23270e;
            if (bVar != null) {
                bVar.onCancelCheck();
            }
            HttpURLConnection httpURLConnection = this.f23274i;
            if (httpURLConnection != null) {
                httpURLConnection.disconnect();
            }
        }
    }

    public final boolean b() {
        Bundle bundleCall = this.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "getDataTransConfirmed", (String) null, (Bundle) null);
        if (bundleCall != null) {
            return bundleCall.getBoolean("confirmed");
        }
        return false;
    }

    public final boolean c() {
        Bundle bundleCall = this.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "getNetworkConnConfirmed", (String) null, (Bundle) null);
        if (bundleCall != null) {
            return bundleCall.getBoolean("confirmed");
        }
        return false;
    }

    public final boolean e() {
        return this.f23269d == null || this.f23268c == null;
    }

    public final boolean f() {
        Bundle bundleCall = this.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "getTime", (String) null, (Bundle) null);
        long j10 = bundleCall != null ? bundleCall.getLong("time") : -1L;
        return j10 == -1 || System.currentTimeMillis() - j10 > 86400000;
    }

    public final boolean g() {
        Bundle bundleCall = this.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "isUpdateAvailable", (String) null, (Bundle) null);
        if (bundleCall != null) {
            return bundleCall.getBoolean("availability");
        }
        return false;
    }

    public final boolean h() {
        Context context = this.f23266a;
        if (!tm.a.V(context)) {
            Log.i("Edge.CheckForUpdates", "needToCheckAppUpdate : SamsungApps is not installed");
            return false;
        }
        if (d(context) == tm.a.O(context, context.getPackageName())) {
            return f();
        }
        j(false);
        return true;
    }

    public final void j(boolean z2) {
        Bundle bundle = new Bundle();
        bundle.putBoolean("availability", z2);
        this.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "setUpdateAvailability", (String) null, bundle);
    }

    public final void k(boolean z2) {
        Bundle bundle = new Bundle();
        bundle.putBoolean("isShow", z2);
        this.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "setUpdatePopupShowState", (String) null, bundle);
    }

    public final void l(b bVar) {
        try {
            Log.i("Edge.CheckForUpdates", "startCheckUpdateAvailable");
            if (e()) {
                return;
            }
            this.f23270e = bVar;
            if (this.f23273h == null) {
                this.f23273h = new a(this, 0);
            }
            this.f23268c.setListener(this.f23273h);
            this.f23268c.bindService(this.f23266a);
        } catch (NullPointerException unused) {
            Log.e("Edge.CheckForUpdates", "Service is already unbinded");
        }
    }

    public final void m() {
        Log.i("Edge.CheckForUpdates", "unbindService");
        SamsungAccountManager samsungAccountManager = this.f23268c;
        Context context = this.f23266a;
        if (samsungAccountManager != null) {
            samsungAccountManager.unbindService(context);
        }
        ExtukManager extukManager = this.f23269d;
        if (extukManager != null) {
            extukManager.unbindService(context);
        }
        this.f23268c = null;
        this.f23269d = null;
        this.f23272g = null;
        this.f23273h = null;
        this.f23270e = null;
    }
}
