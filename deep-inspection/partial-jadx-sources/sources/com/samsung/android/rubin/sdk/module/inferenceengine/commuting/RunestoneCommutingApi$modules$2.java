package com.samsung.android.rubin.sdk.module.inferenceengine.commuting;

import com.samsung.android.rubin.sdk.common.UsingUri;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneCommutingApi$modules$2 extends k implements a {
    final /* synthetic */ RunestoneCommutingApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneCommutingApi$modules$2(RunestoneCommutingApi runestoneCommutingApi) {
        super(0);
        this.this$0 = runestoneCommutingApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<UsingUri> mo181invoke() {
        return uh.a.P(this.this$0.commutingPatternModule, this.this$0.commutingTimeModule);
    }
}
