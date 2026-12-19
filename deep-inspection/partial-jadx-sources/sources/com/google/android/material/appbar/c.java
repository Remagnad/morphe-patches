package com.google.android.material.appbar;

import android.view.View;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import z0.u;

/* JADX INFO: loaded from: classes.dex */
public final class c implements u {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ CoordinatorLayout f5005e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppBarLayout f5006h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f5007i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f5008j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ AppBarLayout.BaseBehavior f5009k;

    public c(AppBarLayout.BaseBehavior baseBehavior, CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout, View view, int i6) {
        this.f5009k = baseBehavior;
        this.f5005e = coordinatorLayout;
        this.f5006h = appBarLayout;
        this.f5007i = view;
        this.f5008j = i6;
    }

    @Override // z0.u
    public final boolean a(View view) {
        this.f5009k.l(this.f5005e, this.f5006h, this.f5007i, 0, this.f5008j, new int[]{0, 0}, 1);
        return true;
    }
}
