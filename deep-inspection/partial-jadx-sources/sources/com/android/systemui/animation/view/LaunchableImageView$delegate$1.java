package com.android.systemui.animation.view;

import kotlin.jvm.internal.k;
import mm.n;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public final class LaunchableImageView$delegate$1 extends k implements c {
    final /* synthetic */ LaunchableImageView this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public LaunchableImageView$delegate$1(LaunchableImageView launchableImageView) {
        super(1);
        this.this$0 = launchableImageView;
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke(((Number) obj).intValue());
        return n.f17980a;
    }

    public final void invoke(int i6) {
        super/*android.widget.ImageView*/.setVisibility(i6);
    }
}
