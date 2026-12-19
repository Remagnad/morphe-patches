package com.samsung.android.rubin.sdk.common;

import android.content.Context;
import android.content.pm.PackageManager;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneVersion$appVersionCode$2 extends k implements a {
    final /* synthetic */ Context $ctx;
    final /* synthetic */ RunestoneVersion this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneVersion$appVersionCode$2(Context context, RunestoneVersion runestoneVersion) {
        super(0);
        this.$ctx = context;
        this.this$0 = runestoneVersion;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Long mo181invoke() {
        long j10;
        try {
            j10 = this.$ctx.getApplicationContext().getPackageManager().getPackageInfo(RunestoneVersion.RUNESTONE_PACKAGE, 0).versionCode;
        } catch (Exception e3) {
            if (e3 instanceof PackageManager.NameNotFoundException) {
                InjectorKt.d(this.this$0.getLogger(), "Runestone package not found!!");
            } else {
                InjectorKt.d(this.this$0.getLogger(), "Undefined exception caught!!");
            }
            j10 = 0;
        }
        return Long.valueOf(j10);
    }
}
