package com.honeyspace.ui.common;

import android.content.Context;
import com.honeyspace.ui.common.util.FastRecyclerViewAnimUtil;
import com.honeyspace.ui.common.util.OverScroller;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class FastRecyclerView$scroller$2 extends k implements um.a {
    final /* synthetic */ Context $context;
    final /* synthetic */ FastRecyclerView this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FastRecyclerView$scroller$2(Context context, FastRecyclerView fastRecyclerView) {
        super(0);
        this.$context = context;
        this.this$0 = fastRecyclerView;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final OverScroller mo181invoke() {
        return new OverScroller(this.$context, FastRecyclerViewAnimUtil.INSTANCE.getSCROLL(), this.this$0.getDvfsManager());
    }
}
