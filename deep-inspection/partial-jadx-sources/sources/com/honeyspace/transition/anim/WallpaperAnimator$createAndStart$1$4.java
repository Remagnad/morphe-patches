package com.honeyspace.transition.anim;

import android.animation.Animator;
import android.graphics.Rect;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class WallpaperAnimator$createAndStart$1$4 extends k implements um.c {
    final /* synthetic */ Rect $bounds;
    final /* synthetic */ WallpaperAnimator this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public WallpaperAnimator$createAndStart$1$4(WallpaperAnimator wallpaperAnimator, Rect rect) {
        super(1);
        this.this$0 = wallpaperAnimator;
        this.$bounds = rect;
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((Animator) obj);
        return n.f17980a;
    }

    public final void invoke(Animator animator) {
        gi.k.m(animator, "it");
        LogTagBuildersKt.info(this.this$0, "wallpaper animation pause");
        WallpaperAnimator wallpaperAnimator = this.this$0;
        wallpaperAnimator.setCurrentRectF(wallpaperAnimator.calculateCurrentRectF(this.$bounds, wallpaperAnimator.currentValue));
    }
}
