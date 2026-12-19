package com.honeyspace.ui.common.drag;

import kotlin.jvm.internal.j;
import mm.n;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public /* synthetic */ class ClipDataHelper$makePendingItem$1$1 extends j implements c {
    public ClipDataHelper$makePendingItem$1$1(Object obj) {
        super(1, obj, ClipDataHelper.class, "cancelCallBack", "cancelCallBack(Z)V");
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke(((Boolean) obj).booleanValue());
        return n.f17980a;
    }

    public final void invoke(boolean z2) {
        ((ClipDataHelper) this.receiver).cancelCallBack(z2);
    }
}
