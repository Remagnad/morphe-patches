package com.android.systemui.animation.view;

import kotlin.jvm.internal.k;
import mm.n;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public final class LaunchableLinearLayout$delegate$1 extends k implements c {
    final /* synthetic */ LaunchableLinearLayout this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public LaunchableLinearLayout$delegate$1(LaunchableLinearLayout launchableLinearLayout) {
        super(1);
        this.this$0 = launchableLinearLayout;
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke(((Number) obj).intValue());
        return n.f17980a;
    }

    public final void invoke(int i6) {
        super/*android.view.View*/.setVisibility(i6);
    }
}
