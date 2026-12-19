package com.samsung.android.rubin.sdk.module.inferenceengine.apppreference;

import com.samsung.android.rubin.sdk.common.UsingUri;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneAppPreferenceApi$modules$2 extends k implements a {
    final /* synthetic */ RunestoneAppPreferenceApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneAppPreferenceApi$modules$2(RunestoneAppPreferenceApi runestoneAppPreferenceApi) {
        super(0);
        this.this$0 = runestoneAppPreferenceApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<UsingUri> mo181invoke() {
        return uh.a.P(this.this$0.preferredAppsModule, this.this$0.appGroupModule, this.this$0.rankGapModule, this.this$0.countryAppModule);
    }
}
