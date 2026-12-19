package com.honeyspace.transition.delegate;

import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class TopTasksDrawManager$Companion$runOnceOnEnd$1 extends k implements um.a {
    final /* synthetic */ um.a $endCallback;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TopTasksDrawManager$Companion$runOnceOnEnd$1(um.a aVar) {
        super(0);
        this.$endCallback = aVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public /* bridge */ /* synthetic */ Object mo181invoke() {
        m139invoke();
        return n.f17980a;
    }

    /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
    public final void m139invoke() {
        this.$endCallback.mo181invoke();
    }
}
