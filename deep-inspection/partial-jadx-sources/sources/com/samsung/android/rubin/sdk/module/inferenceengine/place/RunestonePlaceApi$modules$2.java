package com.samsung.android.rubin.sdk.module.inferenceengine.place;

import com.samsung.android.rubin.sdk.common.UsingUri;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestonePlaceApi$modules$2 extends k implements a {
    final /* synthetic */ RunestonePlaceApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestonePlaceApi$modules$2(RunestonePlaceApi runestonePlaceApi) {
        super(0);
        this.this$0 = runestonePlaceApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<UsingUri> mo181invoke() {
        return uh.a.P(this.this$0.placeEventModule, this.this$0.placePatternModule);
    }
}
