package com.android.systemui.animation;

import kotlin.jvm.internal.k;
import mm.n;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public final class DialogLaunchAnimator$show$animatedDialog$1 extends k implements c {
    final /* synthetic */ DialogLaunchAnimator this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DialogLaunchAnimator$show$animatedDialog$1(DialogLaunchAnimator dialogLaunchAnimator) {
        super(1);
        this.this$0 = dialogLaunchAnimator;
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((AnimatedDialog) obj);
        return n.f17980a;
    }

    public final void invoke(AnimatedDialog animatedDialog) {
        gi.k.m(animatedDialog, "it");
        this.this$0.openedDialogs.remove(animatedDialog);
    }
}
