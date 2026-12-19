package com.honeyspace.ui.common;

import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class FastRecyclerView$orientationHandler$2 extends k implements um.a {
    final /* synthetic */ FastRecyclerView this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FastRecyclerView$orientationHandler$2(FastRecyclerView fastRecyclerView) {
        super(0);
        this.this$0 = fastRecyclerView;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final PortraitPagedViewHandler mo181invoke() {
        return this.this$0.createPortraitPagedViewHandler();
    }
}
