package com.samsung.android.rubin.sdk.module.inferenceengine.sleep;

import com.samsung.android.rubin.sdk.common.UsingUri;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneSleepApi$modules$2 extends k implements a {
    final /* synthetic */ RunestoneSleepApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneSleepApi$modules$2(RunestoneSleepApi runestoneSleepApi) {
        super(0);
        this.this$0 = runestoneSleepApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<UsingUri> mo181invoke() {
        return uh.a.P(this.this$0.sleepTimeModule, this.this$0.wakeTimeModule, this.this$0.sleepPatternModule);
    }
}
