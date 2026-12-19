package com.android.systemui.animation;

import android.graphics.Insets;
import android.graphics.drawable.Drawable;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class GhostedViewLaunchAnimatorController$backgroundInsets$2 extends k implements a {
    final /* synthetic */ GhostedViewLaunchAnimatorController this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GhostedViewLaunchAnimatorController$backgroundInsets$2(GhostedViewLaunchAnimatorController ghostedViewLaunchAnimatorController) {
        super(0);
        this.this$0 = ghostedViewLaunchAnimatorController;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Insets mo181invoke() {
        Insets opticalInsets;
        Drawable drawable = this.this$0.background;
        return (drawable == null || (opticalInsets = drawable.getOpticalInsets()) == null) ? Insets.NONE : opticalInsets;
    }
}
