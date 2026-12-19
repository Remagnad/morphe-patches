package md;

import android.content.Context;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.core.repository.o0;
import com.samsung.app.honeyspace.edge.cocktailsettings.EdgePanels;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends LauncherApps.Callback {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ int f17779c = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f17780a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f17781b;

    public /* synthetic */ h(int i6, Object obj) {
        this.f17780a = i6;
        this.f17781b = obj;
    }

    @Override // android.content.pm.LauncherApps.Callback
    public final void onPackageAdded(String str, UserHandle userHandle) {
        int i6 = this.f17780a;
        Object obj = this.f17781b;
        switch (i6) {
            case 0:
                gi.k.m(userHandle, "user");
                k kVar = (k) obj;
                LogTagBuildersKt.info(kVar, "onPackageAdded: " + str + " / " + userHandle);
                if (str != null) {
                    kVar.f17794n.add(new b(str, userHandle));
                }
                break;
            default:
                android.support.v4.media.e.y("onPackageAdded ", str, "Edge.EdgePanels");
                EdgePanels edgePanels = (EdgePanels) obj;
                edgePanels.f7850l.removeMessages(-4);
                f.l lVar = edgePanels.f7850l;
                lVar.sendMessageDelayed(lVar.obtainMessage(-4), 500L);
                break;
        }
    }

    @Override // android.content.pm.LauncherApps.Callback
    public final void onPackageChanged(String str, UserHandle userHandle) {
        switch (this.f17780a) {
            case 0:
                gi.k.m(userHandle, "user");
                k kVar = (k) this.f17781b;
                LogTagBuildersKt.info(kVar, "onPackageChanged: " + str + " / " + userHandle);
                if (str != null) {
                    Context context = kVar.f17798e;
                    gi.k.m(context, "context");
                    Object systemService = context.getApplicationContext().getSystemService("launcherapps");
                    gi.k.k(systemService, "null cannot be cast to non-null type android.content.pm.LauncherApps");
                    List<LauncherActivityInfo> activityList = ((LauncherApps) systemService).getActivityList(str, userHandle);
                    gi.k.l(activityList, "launcherApps.getActivityList(packageName, user)");
                    if (activityList.isEmpty()) {
                        onPackageRemoved(str, userHandle);
                    }
                    break;
                }
                break;
        }
    }

    @Override // android.content.pm.LauncherApps.Callback
    public final void onPackageRemoved(String str, UserHandle userHandle) {
        int i6 = this.f17780a;
        Object obj = this.f17781b;
        switch (i6) {
            case 0:
                gi.k.m(userHandle, "user");
                k kVar = (k) obj;
                LogTagBuildersKt.info(kVar, "onPackageRemoved: " + str + " / " + userHandle);
                if (str != null) {
                    kVar.f17794n.remove(new b(str, userHandle));
                    kVar.f17795o.removeIf(new com.honeyspace.ui.common.widget.d(24, new o0(str, userHandle, 3)));
                    kVar.f17792l.invoke(str, userHandle);
                }
                break;
            default:
                android.support.v4.media.e.y("onPackageRemoved ", str, "Edge.EdgePanels");
                EdgePanels edgePanels = (EdgePanels) obj;
                edgePanels.f7850l.removeMessages(-4);
                f.l lVar = edgePanels.f7850l;
                lVar.sendMessageDelayed(lVar.obtainMessage(-4), 500L);
                break;
        }
    }

    @Override // android.content.pm.LauncherApps.Callback
    public final void onPackagesAvailable(String[] strArr, UserHandle userHandle, boolean z2) {
        switch (this.f17780a) {
            case 0:
                gi.k.m(strArr, "packageNames");
                gi.k.m(userHandle, "user");
                k kVar = (k) this.f17781b;
                String string = Arrays.toString(strArr);
                gi.k.l(string, "toString(this)");
                LogTagBuildersKt.info(kVar, "onPackagesAvailable: " + string + " / " + userHandle);
                for (String str : strArr) {
                    onPackageAdded(str, userHandle);
                }
                break;
        }
    }

    @Override // android.content.pm.LauncherApps.Callback
    public final void onPackagesSuspended(String[] strArr, UserHandle userHandle) {
        switch (this.f17780a) {
            case 0:
                gi.k.m(strArr, "packageNames");
                gi.k.m(userHandle, "user");
                for (String str : strArr) {
                    if (str != null) {
                        LogTagBuildersKt.info((k) this.f17781b, "onPackagesSuspended : " + str + " user : " + userHandle);
                    }
                }
                break;
            default:
                super.onPackagesSuspended(strArr, userHandle);
                break;
        }
    }

    @Override // android.content.pm.LauncherApps.Callback
    public final void onPackagesUnavailable(String[] strArr, UserHandle userHandle, boolean z2) {
        switch (this.f17780a) {
            case 0:
                gi.k.m(strArr, "packageNames");
                gi.k.m(userHandle, "user");
                k kVar = (k) this.f17781b;
                String string = Arrays.toString(strArr);
                gi.k.l(string, "toString(this)");
                LogTagBuildersKt.info(kVar, "onPackagesUnavailable: " + string + " / " + userHandle);
                for (String str : strArr) {
                    onPackageRemoved(str, userHandle);
                }
                break;
        }
    }

    @Override // android.content.pm.LauncherApps.Callback
    public final void onPackagesUnsuspended(String[] strArr, UserHandle userHandle) {
        switch (this.f17780a) {
            case 0:
                gi.k.m(strArr, "packageNames");
                gi.k.m(userHandle, "user");
                for (String str : strArr) {
                    if (str != null) {
                        LogTagBuildersKt.info((k) this.f17781b, "onPackagesUnsuspended : " + str + " user : " + userHandle);
                    }
                }
                break;
            default:
                super.onPackagesUnsuspended(strArr, userHandle);
                break;
        }
    }
}
