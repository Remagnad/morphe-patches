package com.samsung.android.rubin.sdk.module.inferenceengine.userprofile;

import com.samsung.android.rubin.sdk.module.inferenceengine.userprofile.internal.UserProfileModule;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneUserProfileApi$modules$2 extends k implements a {
    final /* synthetic */ RunestoneUserProfileApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneUserProfileApi$modules$2(RunestoneUserProfileApi runestoneUserProfileApi) {
        super(0);
        this.this$0 = runestoneUserProfileApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<UserProfileModule> mo181invoke() {
        return uh.a.O(this.this$0.userProfileModule);
    }
}
