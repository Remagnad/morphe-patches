package com.samsung.android.rubin.sdk.module.inferenceengine.driving;

import com.samsung.android.rubin.sdk.module.inferenceengine.driving.event.DrivingEventModule;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneDrivingApi$modules$2 extends k implements a {
    final /* synthetic */ RunestoneDrivingApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneDrivingApi$modules$2(RunestoneDrivingApi runestoneDrivingApi) {
        super(0);
        this.this$0 = runestoneDrivingApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<DrivingEventModule> mo181invoke() {
        return uh.a.O(this.this$0.drivingEventModule);
    }
}
