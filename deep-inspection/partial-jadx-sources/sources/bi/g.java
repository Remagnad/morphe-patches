package bi;

import android.app.ActivityOptions;
import android.content.Intent;
import com.honeyspace.common.reflection.ActivityOptionsReflection;
import com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeSettings;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class g implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3828e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeSettings f3829h;

    public /* synthetic */ g(AppsEdgeSettings appsEdgeSettings, int i6) {
        this.f3828e = i6;
        this.f3829h = appsEdgeSettings;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f3828e;
        AppsEdgeSettings appsEdgeSettings = this.f3829h;
        switch (i6) {
            case 0:
                int i10 = AppsEdgeSettings.f7693v;
                gi.k.m(appsEdgeSettings, "this$0");
                gi.a aVar = appsEdgeSettings.appLauncher;
                if (aVar == null) {
                    gi.k.Z("appLauncher");
                    throw null;
                }
                Intent intentC = aVar.c();
                ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
                activityOptionsMakeBasic.setLaunchDisplayId(0);
                new ActivityOptionsReflection().setForceLaunchWindowingMode(activityOptionsMakeBasic, 1);
                new ActivityOptionsReflection().setSplashscreenStyle(activityOptionsMakeBasic, 1);
                appsEdgeSettings.startActivity(intentC, activityOptionsMakeBasic.toBundle());
                return;
            default:
                gi.k.m(appsEdgeSettings, "this$0");
                appsEdgeSettings.f7701q.getClass();
                gi.b.b(appsEdgeSettings);
                return;
        }
    }
}
