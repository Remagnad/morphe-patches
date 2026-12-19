package com.android.systemui.shared.condition;

import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class CombinedCondition$_startStrategy$2 extends k implements um.a {
    final /* synthetic */ CombinedCondition this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CombinedCondition$_startStrategy$2(CombinedCondition combinedCondition) {
        super(0);
        this.this$0 = combinedCondition;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        return Integer.valueOf(this.this$0.calculateStartStrategy());
    }
}
