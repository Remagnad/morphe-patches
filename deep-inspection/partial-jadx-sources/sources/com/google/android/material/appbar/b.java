package com.google.android.material.appbar;

import android.view.View;
import android.widget.ScrollView;
import z0.g;

/* JADX INFO: loaded from: classes.dex */
public final class b extends y0.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ AppBarLayout.BaseBehavior f5004e;

    public b(AppBarLayout.BaseBehavior baseBehavior) {
        this.f5004e = baseBehavior;
    }

    @Override // y0.c
    public final void onInitializeAccessibilityNodeInfo(View view, g gVar) {
        super.onInitializeAccessibilityNodeInfo(view, gVar);
        gVar.l(this.f5004e.f4965r);
        gVar.h(ScrollView.class.getName());
    }
}
