package com.honeyspace.ui.common.pagereorder;

import android.animation.ValueAnimator;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayoutContainer;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class a implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6547e = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ float f6548h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ float f6549i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ValueAnimator f6550j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ LogTag f6551k;

    public /* synthetic */ a(ValueAnimator valueAnimator, PageReorder pageReorder, float f10, float f11) {
        this.f6550j = valueAnimator;
        this.f6551k = pageReorder;
        this.f6548h = f10;
        this.f6549i = f11;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f6547e;
        ValueAnimator valueAnimator2 = this.f6550j;
        float f10 = this.f6549i;
        float f11 = this.f6548h;
        LogTag logTag = this.f6551k;
        switch (i6) {
            case 0:
                PageReorder.startDropAnimation$lambda$38$lambda$37(valueAnimator2, (PageReorder) logTag, f11, f10, valueAnimator);
                break;
            default:
                WorkspaceCellLayoutContainer workspaceCellLayoutContainer = (WorkspaceCellLayoutContainer) logTag;
                int i10 = WorkspaceFastRecyclerView.f7525r;
                k.m(workspaceCellLayoutContainer, "$plusPage");
                k.m(valueAnimator, "it");
                workspaceCellLayoutContainer.setTranslationX(f11 - ((1 - valueAnimator2.getAnimatedFraction()) * f10));
                break;
        }
    }

    public /* synthetic */ a(WorkspaceCellLayoutContainer workspaceCellLayoutContainer, float f10, float f11, ValueAnimator valueAnimator) {
        this.f6551k = workspaceCellLayoutContainer;
        this.f6548h = f10;
        this.f6549i = f11;
        this.f6550j = valueAnimator;
    }
}
