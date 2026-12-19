package com.google.android.material.floatingactionbutton;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.View;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import d6.a;
import i4.e;
import k0.c;
import k0.f;

/* JADX INFO: loaded from: classes.dex */
public class ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior<T> extends c {
    public ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior() {
    }

    @Override // k0.c
    public final /* bridge */ /* synthetic */ boolean b(View view, Rect rect) {
        e.r(view);
        throw null;
    }

    @Override // k0.c
    public final void d(f fVar) {
        if (fVar.f16005h == 0) {
            fVar.f16005h = 80;
        }
    }

    @Override // k0.c
    public final boolean e(CoordinatorLayout coordinatorLayout, View view, View view2) {
        e.r(view);
        throw null;
    }

    @Override // k0.c
    public final boolean i(CoordinatorLayout coordinatorLayout, View view, int i6) {
        e.r(view);
        throw null;
    }

    public ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior(Context context, AttributeSet attributeSet) {
        super(0);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, a.f8345k);
        typedArrayObtainStyledAttributes.getBoolean(0, false);
        typedArrayObtainStyledAttributes.getBoolean(1, true);
        typedArrayObtainStyledAttributes.recycle();
    }
}
