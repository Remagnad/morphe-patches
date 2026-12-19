package com.samsung.android.rubin.sdk.module.generalcollection;

import com.samsung.android.rubin.sdk.module.generalcollection.realtime.RealtimeCollection;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneCollectionApi$modules$2 extends k implements a {
    final /* synthetic */ RunestoneCollectionApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneCollectionApi$modules$2(RunestoneCollectionApi runestoneCollectionApi) {
        super(0);
        this.this$0 = runestoneCollectionApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<RealtimeCollection> mo181invoke() {
        return uh.a.O(this.this$0.realtimeCollectionModule);
    }
}
