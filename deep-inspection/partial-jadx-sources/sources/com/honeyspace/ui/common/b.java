package com.honeyspace.ui.common;

import android.view.View;
import androidx.dynamicanimation.animation.i;
import androidx.dynamicanimation.animation.k;
import com.honeyspace.ui.common.util.RangeMapperUtils;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class b implements i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6500a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ float f6501b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ float f6502c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f6503d;

    public /* synthetic */ b(Object obj, float f10, float f11, int i6) {
        this.f6500a = i6;
        this.f6503d = obj;
        this.f6501b = f10;
        this.f6502c = f11;
    }

    @Override // androidx.dynamicanimation.animation.i
    public final void a(k kVar, float f10, float f11) {
        int i6 = this.f6500a;
        Object obj = this.f6503d;
        switch (i6) {
            case 0:
                CellLayout.dropViewToCell$lambda$12$lambda$10((View) obj, this.f6501b, this.f6502c, kVar, f10, f11);
                return;
            default:
                qe.k kVar2 = (qe.k) obj;
                gi.k.m(kVar2, "this$0");
                View view = kVar2.f20906x;
                if (view == null) {
                    gi.k.Z("targetView");
                    throw null;
                }
                float fI = uh.a.I(view, kVar2.a());
                View view2 = kVar2.f20906x;
                if (view2 == null) {
                    gi.k.Z("targetView");
                    throw null;
                }
                kVar2.e(kVar2.f20890e, view2, fI);
                View view3 = kVar2.f20906x;
                if (view3 == null) {
                    gi.k.Z("targetView");
                    throw null;
                }
                RangeMapperUtils rangeMapperUtils = RangeMapperUtils.INSTANCE;
                float f12 = this.f6501b;
                view3.setAlpha(rangeMapperUtils.mapRange((f12 - fI) / f12, this.f6502c, 1.0f));
                return;
        }
    }
}
