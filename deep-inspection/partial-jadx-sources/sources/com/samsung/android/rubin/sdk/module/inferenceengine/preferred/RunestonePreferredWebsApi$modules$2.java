package com.samsung.android.rubin.sdk.module.inferenceengine.preferred;

import com.samsung.android.rubin.sdk.module.inferenceengine.preferred.webs.PreferredWebsModule;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestonePreferredWebsApi$modules$2 extends k implements a {
    final /* synthetic */ RunestonePreferredWebsApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestonePreferredWebsApi$modules$2(RunestonePreferredWebsApi runestonePreferredWebsApi) {
        super(0);
        this.this$0 = runestonePreferredWebsApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<PreferredWebsModule> mo181invoke() {
        return uh.a.O(this.this$0.preferredWebsModule);
    }
}
