package com.samsung.android.rubin.sdk.module.inferenceengine.preferred;

import com.samsung.android.rubin.sdk.module.inferenceengine.preferred.setting.PreferredSettingModule;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestonePreferredSettingApi$modules$2 extends k implements a {
    final /* synthetic */ RunestonePreferredSettingApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestonePreferredSettingApi$modules$2(RunestonePreferredSettingApi runestonePreferredSettingApi) {
        super(0);
        this.this$0 = runestonePreferredSettingApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<PreferredSettingModule> mo181invoke() {
        return uh.a.O(this.this$0.preferredSettingModule);
    }
}
