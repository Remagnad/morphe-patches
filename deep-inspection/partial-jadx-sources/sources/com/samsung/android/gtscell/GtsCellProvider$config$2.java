package com.samsung.android.gtscell;

import com.samsung.android.gtscell.data.GtsConfiguration;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsCellProvider$config$2 extends k implements a {
    final /* synthetic */ GtsCellProvider this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GtsCellProvider$config$2(GtsCellProvider gtsCellProvider) {
        super(0);
        this.this$0 = gtsCellProvider;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final GtsConfiguration mo181invoke() {
        return this.this$0.getConfiguration();
    }
}
