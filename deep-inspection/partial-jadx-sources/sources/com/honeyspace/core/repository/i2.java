package com.honeyspace.core.repository;

import android.app.ActivityManager;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class i2 extends g5.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ l2 f5973e;

    public i2(l2 l2Var) {
        this.f5973e = l2Var;
    }

    @Override // g5.g
    public final void M() {
        l2 l2Var = this.f5973e;
        BuildersKt__Builders_commonKt.launch$default(l2Var.f6008e, null, null, new h2(l2Var, null), 3, null);
    }

    @Override // g5.g
    public final void f(ActivityManager.RunningTaskInfo runningTaskInfo) {
        gi.k.m(runningTaskInfo, "p0");
    }

    @Override // g5.g
    public final void x(ActivityManager.RunningTaskInfo runningTaskInfo) {
        gi.k.m(runningTaskInfo, "p0");
    }
}
