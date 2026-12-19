package com.samsung.android.rubin.sdk.module.inferenceengine.smombie;

import com.samsung.android.rubin.sdk.module.inferenceengine.smombie.event.SmombieEventModule;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneSmombieApi$modules$2 extends k implements a {
    final /* synthetic */ RunestoneSmombieApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneSmombieApi$modules$2(RunestoneSmombieApi runestoneSmombieApi) {
        super(0);
        this.this$0 = runestoneSmombieApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<SmombieEventModule> mo181invoke() {
        return uh.a.O(this.this$0.smombieEventModule);
    }
}
