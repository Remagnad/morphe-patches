package com.samsung.android.gtscell.log;

import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class GLogger$Companion$Global$2 extends k implements a {
    final /* synthetic */ GLogger.Companion this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GLogger$Companion$Global$2(GLogger.Companion companion) {
        super(0);
        this.this$0 = companion;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final GLogger mo181invoke() {
        return this.this$0.getLogger("");
    }
}
