package com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent;

import com.samsung.android.rubin.sdk.common.UsingUri;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneGeneralPreferredContentApi$modules$2 extends k implements a {
    final /* synthetic */ RunestoneGeneralPreferredContentApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneGeneralPreferredContentApi$modules$2(RunestoneGeneralPreferredContentApi runestoneGeneralPreferredContentApi) {
        super(0);
        this.this$0 = runestoneGeneralPreferredContentApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<UsingUri> mo181invoke() {
        return uh.a.P(this.this$0.insertionModule, this.this$0.analysisModule, this.this$0.preferenceModule, this.this$0.countModule, this.this$0.deletionModule);
    }
}
