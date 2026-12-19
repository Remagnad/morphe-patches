package com.google.android.material.behavior;

import android.view.MotionEvent;
import android.view.View;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.customview.widget.g;
import com.honeyspace.transition.data.AppTransitionParams;
import f.u0;
import h6.a;
import java.util.WeakHashMap;
import k0.c;
import w6.f;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public class SwipeDismissBehavior<V extends View> extends c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public g f5021a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public f f5022b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f5023c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f5024d = 2;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f5025e = 0.5f;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f5026f = 0.0f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f5027g = 0.5f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final a f5028h = new a(this);

    @Override // k0.c
    public boolean h(CoordinatorLayout coordinatorLayout, View view, MotionEvent motionEvent) {
        boolean zP = this.f5023c;
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            zP = coordinatorLayout.p((int) motionEvent.getX(), view, (int) motionEvent.getY());
            this.f5023c = zP;
        } else if (actionMasked == 1 || actionMasked == 3) {
            this.f5023c = false;
        }
        if (!zP) {
            return false;
        }
        if (this.f5021a == null) {
            this.f5021a = new g(coordinatorLayout.getContext(), coordinatorLayout, this.f5028h);
        }
        return this.f5021a.t(motionEvent);
    }

    @Override // k0.c
    public final boolean i(CoordinatorLayout coordinatorLayout, View view, int i6) {
        WeakHashMap weakHashMap = y0.f25901a;
        if (k0.c(view) == 0) {
            k0.s(view, 1);
            y0.h(AppTransitionParams.TransitionParams.FLAG_WIDTH, view);
            y0.f(0, view);
            if (t(view)) {
                y0.i(view, z0.f.f26195j, new u0(26, this));
            }
        }
        return false;
    }

    @Override // k0.c
    public final boolean s(CoordinatorLayout coordinatorLayout, View view, MotionEvent motionEvent) {
        g gVar = this.f5021a;
        if (gVar == null) {
            return false;
        }
        gVar.m(motionEvent);
        return true;
    }

    public boolean t(View view) {
        return true;
    }
}
