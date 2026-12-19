package com.honeyspace.ui.common.taskChangerLayout;

import android.content.Context;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class DisplayStyleRepository$windowContext$2 extends k implements a {
    final /* synthetic */ DisplayStyleRepository this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DisplayStyleRepository$windowContext$2(DisplayStyleRepository displayStyleRepository) {
        super(0);
        this.this$0 = displayStyleRepository;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Context mo181invoke() {
        return this.this$0.createWindowContext(0);
    }
}
