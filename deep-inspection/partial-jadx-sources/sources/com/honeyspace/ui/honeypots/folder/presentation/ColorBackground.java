package com.honeyspace.ui.honeypots.folder.presentation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import gi.k;
import m6.b;

/* JADX INFO: loaded from: classes2.dex */
public final class ColorBackground extends View {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ColorBackground(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        setOutlineProvider(new b(this, 1));
    }
}
