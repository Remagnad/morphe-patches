package com.honeyspace.common.ui.window;

import android.animation.ValueAnimator;
import android.graphics.Point;
import android.view.WindowManager;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.ui.common.model.FolderType;
import gi.k;
import kotlin.jvm.internal.z;
import ra.g0;
import um.f;
import xb.m0;
import yi.i;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f5813e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f5814h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f5815i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f5816j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Object f5817k;

    public /* synthetic */ a(Object obj, Object obj2, Object obj3, Object obj4, int i6) {
        this.f5813e = i6;
        this.f5814h = obj;
        this.f5815i = obj2;
        this.f5816j = obj3;
        this.f5817k = obj4;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        float animatedFraction;
        int i6 = this.f5813e;
        Object obj = this.f5817k;
        Object obj2 = this.f5816j;
        Object obj3 = this.f5815i;
        Object obj4 = this.f5814h;
        switch (i6) {
            case 0:
                PanelWindow.animateToNewPosition$lambda$1((WindowManager.LayoutParams) obj4, (Point) obj3, (Point) obj2, (PanelWindow) obj, valueAnimator);
                break;
            case 1:
                g0 g0Var = (g0) obj4;
                z zVar = (z) obj3;
                k.m(g0Var, "this$0");
                k.m(zVar, "$changedState");
                k.m(valueAnimator, "it");
                g0Var.r(((ValueAnimator) obj2).getAnimatedFraction(), (HoneyState) zVar.f16619e, (f) obj);
                break;
            case 2:
                m0 m0Var = (m0) obj4;
                z zVar2 = (z) obj2;
                k.m(m0Var, "this$0");
                k.m(zVar2, "$changedState");
                k.m(valueAnimator, "it");
                Object animatedValue = ((ValueAnimator) obj3).getAnimatedValue();
                k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                m0Var.r(((Float) animatedValue).floatValue(), (HoneyState) zVar2.f16619e, (f) obj);
                break;
            default:
                i iVar = (i) obj4;
                HoneyState honeyState = (HoneyState) obj3;
                ValueAnimator valueAnimator2 = (ValueAnimator) obj;
                AppScreen.Normal normal = i.D;
                k.m(iVar, "this$0");
                k.m(honeyState, "$state");
                k.m(valueAnimator, "it");
                if (!k.d((FolderType) obj2, FolderType.PopupType.INSTANCE) || k.d(honeyState, i.E)) {
                    animatedFraction = valueAnimator2.getAnimatedFraction();
                } else {
                    float f10 = 1;
                    animatedFraction = f10 - (valueAnimator2.getAnimatedFraction() * f10);
                }
                iVar.changeState(honeyState, animatedFraction);
                break;
        }
    }
}
