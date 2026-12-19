package com.honeyspace.transition.anim;

import android.animation.ValueAnimator;
import android.content.res.Resources;
import android.graphics.Path;
import android.graphics.Rect;
import android.util.FloatProperty;
import android.view.View;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.transition.floating.IconShape;
import com.honeyspace.transition.utils.SurfaceTransaction;
import com.honeyspace.ui.common.animation.SpringAnimationBuilder;
import gi.k;
import um.f;
import vc.i;
import xd.f1;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6391e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f6392h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f6393i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f6394j;

    public /* synthetic */ d(Object obj, Object obj2, int i6, Object obj3) {
        this.f6391e = i6;
        this.f6392h = obj;
        this.f6393i = obj2;
        this.f6394j = obj3;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f6391e;
        Object obj = this.f6394j;
        Object obj2 = this.f6393i;
        Object obj3 = this.f6392h;
        switch (i6) {
            case 0:
                WallpaperAnimator.createAndStart$lambda$3$lambda$0((WallpaperAnimator) obj3, (SurfaceTransaction) obj2, (Rect) obj, valueAnimator);
                break;
            case 1:
                IconShape.PathShape.createRevealAnimator$lambda$0((Path) obj3, (ValueAnimator.AnimatorUpdateListener) obj2, (View) obj, valueAnimator);
                break;
            case 2:
                SpringAnimationBuilder.build$lambda$8$lambda$7((FloatProperty) obj3, obj2, (SpringAnimationBuilder) obj, valueAnimator);
                break;
            case 3:
                f fVar = (f) obj3;
                i iVar = (i) obj2;
                HoneyState honeyState = (HoneyState) obj;
                k.m(iVar, "this$0");
                k.m(honeyState, "$honeyState");
                k.m(valueAnimator, "it");
                if (fVar != null) {
                    Resources resources = ContextExtensionKt.getHomeContext(iVar.getContext()).getResources();
                    k.l(resources, "context.getHomeContext().resources");
                    Object animatedValue = valueAnimator.getAnimatedValue();
                    k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                    fVar.invoke(resources, honeyState, (Float) animatedValue);
                }
                break;
            case 4:
                fd.k kVar = (fd.k) obj3;
                HoneyState honeyState2 = (HoneyState) obj2;
                k.m(kVar, "this$0");
                k.m(honeyState2, "$state");
                k.m(valueAnimator, "it");
                kVar.f11082e.y(honeyState2, ((ValueAnimator) obj).getAnimatedFraction());
                break;
            default:
                ((View) obj3).setTranslationY((1.0f - ((ValueAnimator) obj).getAnimatedFraction()) * ((f1) obj2).f25490m);
                break;
        }
    }
}
