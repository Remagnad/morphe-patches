package com.honeyspace.ui.common.iconview;

import android.content.Context;
import android.util.TypedValue;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class IconView$minusButtonXOffset$2 extends k implements um.a {
    final /* synthetic */ Context $context;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public IconView$minusButtonXOffset$2(Context context) {
        super(0);
        this.$context = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Float mo181invoke() {
        return Float.valueOf(TypedValue.applyDimension(1, 4.0f, this.$context.getResources().getDisplayMetrics()));
    }
}
