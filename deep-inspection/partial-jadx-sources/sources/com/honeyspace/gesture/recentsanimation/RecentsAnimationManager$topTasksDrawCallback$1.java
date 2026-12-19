package com.honeyspace.gesture.recentsanimation;

import android.graphics.RectF;
import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class RecentsAnimationManager$topTasksDrawCallback$1 extends k implements um.c {
    public static final RecentsAnimationManager$topTasksDrawCallback$1 INSTANCE = new RecentsAnimationManager$topTasksDrawCallback$1();

    public RecentsAnimationManager$topTasksDrawCallback$1() {
        super(1);
    }

    public final void invoke(RectF rectF) {
        gi.k.m(rectF, "it");
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((RectF) obj);
        return n.f17980a;
    }
}
