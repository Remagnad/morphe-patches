package com.honeyspace.ui.common.drag;

import gi.k;
import kotlin.jvm.internal.j;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public /* synthetic */ class ClipDataHelper$makePendingItem$1$2 extends j implements e {
    public ClipDataHelper$makePendingItem$1$2(Object obj) {
        super(2, obj, ClipDataHelper.class, "successCallBack", "successCallBack(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V");
    }

    @Override // um.e
    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
        invoke((DropTarget) obj, (DragInfo) obj2);
        return n.f17980a;
    }

    public final void invoke(DropTarget dropTarget, DragInfo dragInfo) {
        k.m(dropTarget, "p0");
        k.m(dragInfo, "p1");
        ((ClipDataHelper) this.receiver).successCallBack(dropTarget, dragInfo);
    }
}
