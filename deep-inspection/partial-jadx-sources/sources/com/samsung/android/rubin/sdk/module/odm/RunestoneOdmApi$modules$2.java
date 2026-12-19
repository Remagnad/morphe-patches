package com.samsung.android.rubin.sdk.module.odm;

import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneOdmApi$modules$2 extends k implements a {
    final /* synthetic */ RunestoneOdmApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneOdmApi$modules$2(RunestoneOdmApi runestoneOdmApi) {
        super(0);
        this.this$0 = runestoneOdmApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<RunestoneOdmModule> mo181invoke() {
        return uh.a.O(this.this$0.odmModule);
    }
}
