package com.google.android.material.tabs;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.NinePatchDrawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.animation.AlphaAnimation;
import android.view.animation.AnimationSet;
import android.view.animation.LinearInterpolator;
import android.view.animation.PathInterpolator;
import android.view.animation.ScaleAnimation;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;
import k9.a;
import n0.g;
import y0.k0;
import y0.y0;
import z6.b;

/* JADX INFO: loaded from: classes.dex */
public class SeslTabRoundRectIndicator extends b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public AnimationSet f5238e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinearInterpolator f5239h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final PathInterpolator f5240i;

    public SeslTabRoundRectIndicator(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f5239h = new LinearInterpolator();
        this.f5240i = new PathInterpolator(0.22f, 0.25f, 0.0f, 1.0f);
        boolean zA0 = a.a0(context);
        int i6 = zA0 ? R.drawable.sesl_tablayout_subtab_indicator_background_light : R.drawable.sesl_tablayout_subtab_indicator_background_dark;
        Object obj = g.f17990a;
        Drawable drawableB = o0.b.b(context, i6);
        WeakHashMap weakHashMap = y0.f25901a;
        k0.q(this, drawableB);
        e(getResources().getColor(zA0 ? R.color.sesl_tablayout_subtab_background_stroke_color_light : R.color.sesl_tablayout_subtab_background_stroke_color_dark));
    }

    @Override // z6.b
    public final void a() {
        AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 0.0f);
        alphaAnimation.setDuration(0L);
        alphaAnimation.setFillAfter(true);
        startAnimation(alphaAnimation);
        setAlpha(0.0f);
    }

    @Override // z6.b
    public final void b() {
        setAlpha(1.0f);
        AlphaAnimation alphaAnimation = new AlphaAnimation(1.0f, 1.0f);
        alphaAnimation.setDuration(0L);
        alphaAnimation.setFillAfter(true);
        startAnimation(alphaAnimation);
    }

    @Override // z6.b
    public final void c() {
        setAlpha(1.0f);
        AnimationSet animationSet = new AnimationSet(false);
        this.f5238e = animationSet;
        animationSet.setFillAfter(true);
        this.f5238e.setAnimationListener(new p3.g(this, 1));
        ScaleAnimation scaleAnimation = new ScaleAnimation(1.0f, 0.95f, 1.0f, 0.95f, 1, 0.5f, 1, 0.5f);
        scaleAnimation.setDuration(250L);
        scaleAnimation.setInterpolator(this.f5240i);
        scaleAnimation.setFillAfter(true);
        this.f5238e.addAnimation(scaleAnimation);
        if (!isSelected()) {
            AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
            alphaAnimation.setDuration(100L);
            alphaAnimation.setFillAfter(true);
            alphaAnimation.setInterpolator(this.f5239h);
            this.f5238e.addAnimation(alphaAnimation);
        }
        startAnimation(this.f5238e);
    }

    @Override // z6.b
    public final void d() {
        setAlpha(1.0f);
        AnimationSet animationSet = new AnimationSet(false);
        animationSet.setFillAfter(true);
        ScaleAnimation scaleAnimation = new ScaleAnimation(0.95f, 1.0f, 0.95f, 1.0f, 1, 0.5f, 1, 0.5f);
        scaleAnimation.setDuration(350L);
        scaleAnimation.setInterpolator(this.f5240i);
        scaleAnimation.setFillAfter(true);
        animationSet.addAnimation(scaleAnimation);
        startAnimation(animationSet);
    }

    public final void e(int i6) {
        if (getBackground() instanceof NinePatchDrawable) {
            return;
        }
        getBackground().setTint(i6);
        if (isSelected()) {
            return;
        }
        a();
    }

    @Override // android.view.View
    public final void onVisibilityChanged(View view, int i6) {
        super.onVisibilityChanged(view, i6);
        if (i6 == 0 || isSelected()) {
            return;
        }
        a();
    }

    @Override // z6.b
    public void setSelectedIndicatorColor(int i6) {
        e(i6);
    }
}
