package com.honeyspace.ui.common.iconview;

import kotlin.jvm.internal.j;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public /* synthetic */ class IconView$bounceAnimatorListener$2 extends j implements um.a {
    public IconView$bounceAnimatorListener$2(Object obj) {
        super(0, obj, IconView.class, "resetTranslation", "resetTranslation()V");
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public /* bridge */ /* synthetic */ Object mo181invoke() {
        m160invoke();
        return n.f17980a;
    }

    /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
    public final void m160invoke() {
        ((IconView) this.receiver).resetTranslation();
    }
}
