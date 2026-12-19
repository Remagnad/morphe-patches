package com.samsung.android.rubin.sdk.module.inferenceengine.searchrecommend;

import com.samsung.android.rubin.sdk.common.UsingUri;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneSearchRecommendApi$modules$2 extends k implements a {
    final /* synthetic */ RunestoneSearchRecommendApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneSearchRecommendApi$modules$2(RunestoneSearchRecommendApi runestoneSearchRecommendApi) {
        super(0);
        this.this$0 = runestoneSearchRecommendApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<UsingUri> mo181invoke() {
        return uh.a.P(this.this$0.settingsModule, this.this$0.sFinderModule);
    }
}
