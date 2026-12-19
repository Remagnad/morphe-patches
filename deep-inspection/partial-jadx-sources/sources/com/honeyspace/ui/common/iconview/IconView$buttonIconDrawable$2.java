package com.honeyspace.ui.common.iconview;

import android.content.Context;
import android.graphics.drawable.Drawable;
import com.honeyspace.ui.common.R;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class IconView$buttonIconDrawable$2 extends k implements um.a {
    final /* synthetic */ Context $context;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public IconView$buttonIconDrawable$2(Context context) {
        super(0);
        this.$context = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Drawable mo181invoke() {
        return this.$context.getDrawable(R.drawable.check_selected_icon);
    }
}
