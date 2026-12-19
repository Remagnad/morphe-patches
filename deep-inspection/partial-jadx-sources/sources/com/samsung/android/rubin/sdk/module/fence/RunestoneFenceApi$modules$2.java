package com.samsung.android.rubin.sdk.module.fence;

import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneFenceApi$modules$2 extends k implements a {
    final /* synthetic */ RunestoneFenceApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneFenceApi$modules$2(RunestoneFenceApi runestoneFenceApi) {
        super(0);
        this.this$0 = runestoneFenceApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<Object> mo181invoke() {
        return uh.a.P(this.this$0.additionModule, this.this$0.removalModule, this.this$0.informationModule);
    }
}
