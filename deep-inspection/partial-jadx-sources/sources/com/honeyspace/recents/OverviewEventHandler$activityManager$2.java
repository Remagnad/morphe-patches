package com.honeyspace.recents;

import android.app.ActivityManager;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class OverviewEventHandler$activityManager$2 extends k implements a {
    final /* synthetic */ OverviewEventHandler this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public OverviewEventHandler$activityManager$2(OverviewEventHandler overviewEventHandler) {
        super(0);
        this.this$0 = overviewEventHandler;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final ActivityManager mo181invoke() {
        Object systemService = this.this$0.context.getSystemService("activity");
        gi.k.k(systemService, "null cannot be cast to non-null type android.app.ActivityManager");
        return (ActivityManager) systemService;
    }
}
