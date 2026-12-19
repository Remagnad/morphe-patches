package com.honeyspace.ui.honeypots.tasklist.presentation;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import android.widget.TextView;
import androidx.compose.ui.platform.m;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import gi.k;
import hc.c;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class DigitalWellBeing extends TextView {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f7274e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float f7275h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final float f7276i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final j f7277j;

    public DigitalWellBeing(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f7277j = k.G(new c(18, this));
        RecentStyler.RecentStyleData value = getStyler().getRecent().getValue();
        float sceneRadius = value.getSceneRadius();
        this.f7275h = sceneRadius;
        this.f7276i = QuickStepContract.getWindowCornerRadius(getContext()) * value.getSceneScale().x;
        setCornerRadius(sceneRadius);
        setOutlineProvider(new m(1));
        setClipToOutline(true);
    }

    private final RecentStyler getStyler() {
        return (RecentStyler) this.f7277j.getValue();
    }

    public final float getCornerRadius() {
        return this.f7274e;
    }

    public final float getFullCornerRadius() {
        return this.f7276i;
    }

    public final float getShrinkCornerRadius() {
        return this.f7275h;
    }

    public final void setCornerRadius(float f10) {
        Drawable background = getBackground();
        k.k(background, "null cannot be cast to non-null type android.graphics.drawable.GradientDrawable");
        ((GradientDrawable) background).setCornerRadius(f10);
        this.f7274e = f10;
    }
}
