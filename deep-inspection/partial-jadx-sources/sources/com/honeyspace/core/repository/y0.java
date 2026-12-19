package com.honeyspace.core.repository;

import android.app.ActivityManager;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class y0 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6188e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ d1 f6189h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ y0(d1 d1Var, int i6) {
        super(0);
        this.f6188e = i6;
        this.f6189h = d1Var;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f6188e;
        d1 d1Var = this.f6189h;
        switch (i6) {
            case 0:
                return d1Var.f5885e.getPackageName();
            default:
                Object systemService = d1Var.f5885e.getSystemService("activity");
                ActivityManager activityManager = systemService instanceof ActivityManager ? (ActivityManager) systemService : null;
                if (activityManager != null) {
                    LogTagBuildersKt.infoToFile$default(d1Var, d1Var.f5885e, d1Var.f5886h, "force stop by themeUpdateEvent", null, 8, null);
                    BuildersKt__Builders_commonKt.launch$default(d1Var.f5886h, null, null, new z0(activityManager, d1Var, null), 3, null);
                } else {
                    LogTagBuildersKt.infoToFile$default(d1Var, d1Var.f5885e, d1Var.f5886h, "kill process by themeUpdateEvent", null, 8, null);
                    BuildersKt__Builders_commonKt.launch$default(d1Var.f5886h, null, null, new a1(null), 3, null);
                }
                return mm.n.f17980a;
        }
    }
}
