package com.honeyspace.common.boost;

import android.content.Context;
import kotlin.jvm.internal.k;
import mm.n;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class CustomFrequencyManager$customFreqManager$2 extends k implements a {
    final /* synthetic */ Context $context;
    final /* synthetic */ CustomFrequencyManager this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CustomFrequencyManager$customFreqManager$2(CustomFrequencyManager customFrequencyManager, Context context) {
        super(0);
        this.this$0 = customFrequencyManager;
        this.$context = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public /* bridge */ /* synthetic */ Object mo181invoke() {
        m60invoke();
        return n.f17980a;
    }

    /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
    public final void m60invoke() {
        this.this$0.getSystemService(this.$context);
    }
}
