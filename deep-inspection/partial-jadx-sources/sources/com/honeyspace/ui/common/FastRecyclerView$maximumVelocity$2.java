package com.honeyspace.ui.common;

import android.content.Context;
import android.view.ViewConfiguration;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class FastRecyclerView$maximumVelocity$2 extends k implements um.a {
    final /* synthetic */ Context $context;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FastRecyclerView$maximumVelocity$2(Context context) {
        super(0);
        this.$context = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        return Integer.valueOf(ViewConfiguration.get(this.$context).getScaledMaximumFlingVelocity());
    }
}
