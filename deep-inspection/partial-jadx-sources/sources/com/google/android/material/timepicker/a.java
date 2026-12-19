package com.google.android.material.timepicker;

import android.content.Context;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public abstract class a extends y0.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final z0.f f5388e;

    public a(Context context, int i6) {
        this.f5388e = new z0.f(16, context.getString(i6));
    }

    @Override // y0.c
    public void onInitializeAccessibilityNodeInfo(View view, z0.g gVar) {
        super.onInitializeAccessibilityNodeInfo(view, gVar);
        gVar.b(this.f5388e);
    }
}
