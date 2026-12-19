package com.google.android.material.timepicker;

import android.content.Context;
import android.view.View;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class m extends a {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f5406h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ n f5407i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ m(n nVar, Context context, int i6, int i10) {
        super(context, i6);
        this.f5406h = i10;
        this.f5407i = nVar;
    }

    @Override // com.google.android.material.timepicker.a, y0.c
    public final void onInitializeAccessibilityNodeInfo(View view, z0.g gVar) {
        int i6 = this.f5406h;
        n nVar = this.f5407i;
        switch (i6) {
            case 0:
                super.onInitializeAccessibilityNodeInfo(view, gVar);
                gVar.k(view.getResources().getString(R.string.material_hour_suffix, String.valueOf(nVar.f5412h.b())));
                break;
            default:
                super.onInitializeAccessibilityNodeInfo(view, gVar);
                gVar.k(view.getResources().getString(R.string.material_minute_suffix, String.valueOf(nVar.f5412h.f5403k)));
                break;
        }
    }
}
