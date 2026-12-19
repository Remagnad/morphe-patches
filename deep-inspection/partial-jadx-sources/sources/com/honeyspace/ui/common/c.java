package com.honeyspace.ui.common;

import android.view.View;
import android.widget.ImageView;
import androidx.dynamicanimation.animation.h;
import androidx.dynamicanimation.animation.k;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.appscreen.presentation.DragGuide;
import com.honeyspace.ui.honeypots.homescreen.droptargetbar.CancelDropTarget;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class c implements h {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6504e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f6505h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f6506i;

    public /* synthetic */ c(View view, View view2, int i6) {
        this.f6504e = i6;
        this.f6506i = view;
        this.f6505h = view2;
    }

    @Override // androidx.dynamicanimation.animation.h
    public final void onAnimationEnd(k kVar, boolean z2, float f10, float f11) {
        View view = this.f6505h;
        int i6 = this.f6504e;
        Object obj = this.f6506i;
        switch (i6) {
            case 0:
                CellLayout.dropViewToCell$lambda$12$lambda$11((CellLayout) obj, view, kVar, z2, f10, f11);
                break;
            case 1:
                um.a aVar = (um.a) obj;
                int i10 = DragGuide.f6720j;
                gi.k.m(view, "$dropView");
                gi.k.m(aVar, "$onEndCallBack");
                ViewExtensionKt.removeFromParent(view);
                aVar.mo181invoke();
                break;
            case 2:
                IconView iconView = (IconView) obj;
                gi.k.m(iconView, "$targetView");
                gi.k.m(view, "$dropView");
                iconView.setVisibility(0);
                ViewExtensionKt.removeFromParent(view);
                break;
            default:
                CancelDropTarget cancelDropTarget = (CancelDropTarget) obj;
                int i11 = CancelDropTarget.f6869q;
                gi.k.m(view, "$dropView");
                gi.k.m(cancelDropTarget, "this$0");
                ViewExtensionKt.removeFromParent(view);
                cancelDropTarget.f6874k = false;
                um.a aVar2 = cancelDropTarget.f6879p;
                if (aVar2 != null) {
                    aVar2.mo181invoke();
                }
                break;
        }
    }

    public /* synthetic */ c(ImageView imageView, Object obj, int i6) {
        this.f6504e = i6;
        this.f6505h = imageView;
        this.f6506i = obj;
    }
}
