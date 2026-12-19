package com.google.android.material.timepicker;

import android.content.Context;
import android.view.View;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class r extends a {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f5422h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ l f5423i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ r(Context context, int i6, l lVar, int i10) {
        super(context, i6);
        this.f5422h = i10;
        this.f5423i = lVar;
    }

    @Override // com.google.android.material.timepicker.a, y0.c
    public final void onInitializeAccessibilityNodeInfo(View view, z0.g gVar) {
        int i6 = this.f5422h;
        l lVar = this.f5423i;
        switch (i6) {
            case 0:
                super.onInitializeAccessibilityNodeInfo(view, gVar);
                gVar.k(view.getResources().getString(R.string.material_hour_suffix, String.valueOf(lVar.b())));
                break;
            default:
                super.onInitializeAccessibilityNodeInfo(view, gVar);
                gVar.k(view.getResources().getString(R.string.material_minute_suffix, String.valueOf(lVar.f5403k)));
                break;
        }
    }
}
