package com.samsung.android.rubin.sdk.module.inferenceengine.preferred;

import com.samsung.android.rubin.sdk.module.inferenceengine.preferred.contacts.PreferredContactsModule;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestonePreferredContactsApi$modules$2 extends k implements a {
    final /* synthetic */ RunestonePreferredContactsApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestonePreferredContactsApi$modules$2(RunestonePreferredContactsApi runestonePreferredContactsApi) {
        super(0);
        this.this$0 = runestonePreferredContactsApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<PreferredContactsModule> mo181invoke() {
        return uh.a.O(this.this$0.preferredContactsModule);
    }
}
