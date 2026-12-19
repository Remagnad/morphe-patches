package com.samsung.android.honeyboard.support.category;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.ImageButton;
import android.widget.ImageView;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public class CategoryImageButton extends ImageButton {
    public CategoryImageButton(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0, 0);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CategoryImageButton(Context context, AttributeSet attributeSet, int i6, int i10) {
        super(context, attributeSet, i6, i10);
        k.n(context, "context");
        setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        setClickable(true);
        setFocusable(true);
        setSoundEffectsEnabled(false);
        setLongClickable(false);
    }
}
