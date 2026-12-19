package com.honeyspace.ui.common.tss;

import android.content.SharedPreferences;
import com.honeyspace.common.utils.BnrUtils;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class TrueSingleSkuOperator$tssPref$2 extends k implements a {
    final /* synthetic */ TrueSingleSkuOperator this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TrueSingleSkuOperator$tssPref$2(TrueSingleSkuOperator trueSingleSkuOperator) {
        super(0);
        this.this$0 = trueSingleSkuOperator;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final SharedPreferences mo181invoke() {
        return this.this$0.context.getSharedPreferences(BnrUtils.TSS_PREFERENCES_KEY, 0);
    }
}
