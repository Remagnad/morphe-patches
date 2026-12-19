package com.samsung.android.honeyboard.support.category;

import android.content.Context;
import android.util.AttributeSet;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public class CategoryKeyboardImageButton extends CategoryImageButton {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f7647e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CategoryKeyboardImageButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0, 0);
        k.n(context, "context");
        this.f7647e = 1;
    }

    public final void setMode(int i6) {
        if (this.f7647e != i6) {
            this.f7647e = i6;
        }
    }
}
