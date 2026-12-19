package f9;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.LauncherApps;
import android.os.Process;
import android.util.Log;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class m0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f10645a;

    @Inject
    public m0(@ApplicationContext Context context) {
        gi.k.m(context, "context");
        this.f10645a = context;
    }

    public final boolean a(ComponentName componentName) {
        try {
            return ((LauncherApps) this.f10645a.getSystemService(LauncherApps.class)).isActivityEnabled(componentName, Process.myUserHandle());
        } catch (Exception e3) {
            Log.e("PackageDataSource", "e: " + e3);
            return false;
        }
    }
}
