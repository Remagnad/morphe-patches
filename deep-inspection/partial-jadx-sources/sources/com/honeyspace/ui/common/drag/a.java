package com.honeyspace.ui.common.drag;

import android.animation.ValueAnimator;
import com.honeyspace.ui.common.iconview.IconView;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class a implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6512e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ float f6513h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ float f6514i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f6515j;

    public /* synthetic */ a(Object obj, float f10, float f11, int i6) {
        this.f6512e = i6;
        this.f6515j = obj;
        this.f6513h = f10;
        this.f6514i = f11;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f6512e;
        float f10 = this.f6514i;
        float f11 = this.f6513h;
        Object obj = this.f6515j;
        switch (i6) {
            case 0:
                DragOutlinePresenter.animate$lambda$1$lambda$0((DragOutlinePresenter) obj, f11, f10, valueAnimator);
                break;
            default:
                IconView.startBounceAnimation$lambda$34$lambda$33((IconView) obj, f11, f10, valueAnimator);
                break;
        }
    }
}
