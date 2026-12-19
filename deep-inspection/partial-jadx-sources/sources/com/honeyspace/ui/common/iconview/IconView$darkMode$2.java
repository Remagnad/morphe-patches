package com.honeyspace.ui.common.iconview;

import android.content.Context;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class IconView$darkMode$2 extends k implements um.a {
    final /* synthetic */ Context $context;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public IconView$darkMode$2(Context context) {
        super(0);
        this.$context = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Boolean mo181invoke() {
        return Boolean.valueOf((this.$context.getResources().getConfiguration().uiMode & 48) == 32);
    }
}
