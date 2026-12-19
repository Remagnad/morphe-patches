package com.android.systemui.animation;

import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class AnimatedDialog$decorView$2 extends k implements a {
    final /* synthetic */ AnimatedDialog this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AnimatedDialog$decorView$2(AnimatedDialog animatedDialog) {
        super(0);
        this.this$0 = animatedDialog;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final ViewGroup mo181invoke() {
        Window window = this.this$0.getDialog().getWindow();
        gi.k.j(window);
        View decorView = window.getDecorView();
        gi.k.k(decorView, "null cannot be cast to non-null type android.view.ViewGroup");
        return (ViewGroup) decorView;
    }
}
