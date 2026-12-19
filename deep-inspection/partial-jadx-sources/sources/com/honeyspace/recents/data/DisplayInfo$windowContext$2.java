package com.honeyspace.recents.data;

import android.content.Context;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class DisplayInfo$windowContext$2 extends k implements a {
    final /* synthetic */ DisplayInfo this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DisplayInfo$windowContext$2(DisplayInfo displayInfo) {
        super(0);
        this.this$0 = displayInfo;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Context mo181invoke() {
        return this.this$0.createWindowContext();
    }
}
