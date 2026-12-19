package com.google.android.material.appbar;

import android.view.View;
import z0.u;

/* JADX INFO: loaded from: classes.dex */
public final class d implements u {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ AppBarLayout f5010e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f5011h;

    public d(AppBarLayout appBarLayout, boolean z2) {
        this.f5010e = appBarLayout;
        this.f5011h = z2;
    }

    @Override // z0.u
    public final boolean a(View view) {
        this.f5010e.setExpanded(this.f5011h);
        return true;
    }
}
