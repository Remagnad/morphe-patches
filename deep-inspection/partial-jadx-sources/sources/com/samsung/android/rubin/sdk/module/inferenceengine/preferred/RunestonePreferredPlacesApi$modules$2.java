package com.samsung.android.rubin.sdk.module.inferenceengine.preferred;

import com.samsung.android.rubin.sdk.module.inferenceengine.preferred.places.PreferredPlacesModule;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestonePreferredPlacesApi$modules$2 extends k implements a {
    final /* synthetic */ RunestonePreferredPlacesApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestonePreferredPlacesApi$modules$2(RunestonePreferredPlacesApi runestonePreferredPlacesApi) {
        super(0);
        this.this$0 = runestonePreferredPlacesApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<PreferredPlacesModule> mo181invoke() {
        return uh.a.O(this.this$0.preferredPlacesModule);
    }
}
