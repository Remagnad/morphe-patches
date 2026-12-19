package com.samsung.android.rubin.sdk.module.inferenceengine.refreshing;

import com.samsung.android.rubin.sdk.module.inferenceengine.refreshing.event.RefreshingEventModule;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneRefreshingEventApi$modules$2 extends k implements a {
    final /* synthetic */ RunestoneRefreshingEventApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneRefreshingEventApi$modules$2(RunestoneRefreshingEventApi runestoneRefreshingEventApi) {
        super(0);
        this.this$0 = runestoneRefreshingEventApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<RefreshingEventModule> mo181invoke() {
        return uh.a.O(this.this$0.refreshingEventModule);
    }
}
