package com.google.android.material.tabs;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import d6.a;
import k9.c;

/* JADX INFO: loaded from: classes.dex */
public class TabItem extends View {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CharSequence f5241e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Drawable f5242h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f5243i;

    public TabItem(Context context, AttributeSet attributeSet) {
        int resourceId;
        super(context, attributeSet);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, a.E);
        this.f5241e = typedArrayObtainStyledAttributes.getText(2);
        this.f5242h = (!typedArrayObtainStyledAttributes.hasValue(0) || (resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0)) == 0) ? typedArrayObtainStyledAttributes.getDrawable(0) : c.E(context, resourceId);
        this.f5243i = typedArrayObtainStyledAttributes.getResourceId(1, 0);
        typedArrayObtainStyledAttributes.recycle();
    }
}
