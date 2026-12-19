package com.samsung.android.rubin.sdk.module.inferenceengine.trip;

import com.samsung.android.rubin.sdk.module.inferenceengine.trip.event.TripEventModule;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneTripApi$modules$2 extends k implements a {
    final /* synthetic */ RunestoneTripApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneTripApi$modules$2(RunestoneTripApi runestoneTripApi) {
        super(0);
        this.this$0 = runestoneTripApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<TripEventModule> mo181invoke() {
        return uh.a.O(this.this$0.tripEventModule);
    }
}
