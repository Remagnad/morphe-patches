package com.samsung.android.rubin.sdk.common;

import android.content.Context;
import android.content.pm.PackageManager;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneVersion$appVersion$2 extends k implements a {
    final /* synthetic */ Context $ctx;
    final /* synthetic */ RunestoneVersion this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneVersion$appVersion$2(Context context, RunestoneVersion runestoneVersion) {
        super(0);
        this.$ctx = context;
        this.this$0 = runestoneVersion;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final String mo181invoke() {
        try {
            String str = this.$ctx.getApplicationContext().getPackageManager().getPackageInfo(RunestoneVersion.RUNESTONE_PACKAGE, 0).versionName;
            return str == null ? RunestoneVersion.NOT_INSTALLED : str;
        } catch (Exception e3) {
            if (e3 instanceof PackageManager.NameNotFoundException) {
                InjectorKt.d(this.this$0.getLogger(), "Runestone package not found!!");
                return RunestoneVersion.NOT_INSTALLED;
            }
            InjectorKt.d(this.this$0.getLogger(), "Undefined exception caught!!");
            return RunestoneVersion.NOT_INSTALLED;
        }
    }
}
