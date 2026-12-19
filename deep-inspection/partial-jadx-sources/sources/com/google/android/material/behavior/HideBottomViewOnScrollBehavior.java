package com.google.android.material.behavior;

import android.content.Context;
import android.support.v4.media.e;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import e6.a;
import java.util.Iterator;
import java.util.LinkedHashSet;
import k0.c;
import o1.d;

/* JADX INFO: loaded from: classes.dex */
public class HideBottomViewOnScrollBehavior<V extends View> extends c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LinkedHashSet f5017a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f5018b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f5019c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ViewPropertyAnimator f5020d;

    public HideBottomViewOnScrollBehavior() {
        this.f5017a = new LinkedHashSet();
        this.f5018b = 0;
        this.f5019c = 2;
    }

    @Override // k0.c
    public boolean i(CoordinatorLayout coordinatorLayout, View view, int i6) {
        this.f5018b = view.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) view.getLayoutParams()).bottomMargin;
        return false;
    }

    @Override // k0.c
    public final void m(CoordinatorLayout coordinatorLayout, View view, View view2, int i6, int i10, int i11, int i12, int i13, int[] iArr) {
        LinkedHashSet linkedHashSet = this.f5017a;
        if (i10 > 0) {
            if (this.f5019c == 1) {
                return;
            }
            ViewPropertyAnimator viewPropertyAnimator = this.f5020d;
            if (viewPropertyAnimator != null) {
                viewPropertyAnimator.cancel();
                view.clearAnimation();
            }
            this.f5019c = 1;
            Iterator it = linkedHashSet.iterator();
            if (it.hasNext()) {
                e.w(it.next());
                throw null;
            }
            t(view, this.f5018b + 0, 175L, a.f9221c);
            return;
        }
        if (i10 < 0) {
            if (this.f5019c == 2) {
                return;
            }
            ViewPropertyAnimator viewPropertyAnimator2 = this.f5020d;
            if (viewPropertyAnimator2 != null) {
                viewPropertyAnimator2.cancel();
                view.clearAnimation();
            }
            this.f5019c = 2;
            Iterator it2 = linkedHashSet.iterator();
            if (it2.hasNext()) {
                e.w(it2.next());
                throw null;
            }
            t(view, 0, 225L, a.f9222d);
        }
    }

    @Override // k0.c
    public boolean q(CoordinatorLayout coordinatorLayout, View view, View view2, View view3, int i6, int i10) {
        return i6 == 2;
    }

    public final void t(View view, int i6, long j10, d dVar) {
        this.f5020d = view.animate().translationY(i6).setInterpolator(dVar).setDuration(j10).setListener(new androidx.appcompat.widget.e(5, this));
    }

    public HideBottomViewOnScrollBehavior(Context context, AttributeSet attributeSet) {
        super(0);
        this.f5017a = new LinkedHashSet();
        this.f5018b = 0;
        this.f5019c = 2;
    }
}
