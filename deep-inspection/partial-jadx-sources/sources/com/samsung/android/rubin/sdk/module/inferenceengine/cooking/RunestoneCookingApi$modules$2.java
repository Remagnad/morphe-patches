package com.samsung.android.rubin.sdk.module.inferenceengine.cooking;

import com.samsung.android.rubin.sdk.module.inferenceengine.cooking.cookingtime.CookingEventModule;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneCookingApi$modules$2 extends k implements a {
    final /* synthetic */ RunestoneCookingApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneCookingApi$modules$2(RunestoneCookingApi runestoneCookingApi) {
        super(0);
        this.this$0 = runestoneCookingApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<CookingEventModule> mo181invoke() {
        return uh.a.O(this.this$0.cookingEventModule);
    }
}
