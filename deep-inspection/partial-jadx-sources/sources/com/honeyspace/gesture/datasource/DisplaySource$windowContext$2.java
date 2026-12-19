package com.honeyspace.gesture.datasource;

import android.content.Context;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class DisplaySource$windowContext$2 extends k implements um.a {
    final /* synthetic */ DisplaySource this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DisplaySource$windowContext$2(DisplaySource displaySource) {
        super(0);
        this.this$0 = displaySource;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Context mo181invoke() {
        return this.this$0.createWindowContext(0);
    }
}
