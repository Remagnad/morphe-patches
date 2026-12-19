package com.honeyspace.ui.common.drag;

import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneyType;
import java.util.List;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import mm.n;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class DragInfo {
    private final c cancelCallback;
    private final List<DragItem> dragItems;
    private final e dropCallback;
    private final DragType fromType;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.drag.DragInfo$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements c {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        public AnonymousClass1() {
            super(1);
        }

        public final void invoke(boolean z2) {
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke(((Boolean) obj).booleanValue());
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.drag.DragInfo$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements e {
        public static final AnonymousClass2 INSTANCE = new AnonymousClass2();

        public AnonymousClass2() {
            super(2);
        }

        public final void invoke(DropTarget dropTarget, DragInfo dragInfo) {
            gi.k.m(dropTarget, "<anonymous parameter 0>");
            gi.k.m(dragInfo, "<anonymous parameter 1>");
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            invoke((DropTarget) obj, (DragInfo) obj2);
            return n.f17980a;
        }
    }

    public DragInfo(List<DragItem> list, DragType dragType, c cVar, e eVar) {
        gi.k.m(list, "dragItems");
        gi.k.m(dragType, "fromType");
        gi.k.m(cVar, "cancelCallback");
        gi.k.m(eVar, "dropCallback");
        this.dragItems = list;
        this.fromType = dragType;
        this.cancelCallback = cVar;
        this.dropCallback = eVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ DragInfo copy$default(DragInfo dragInfo, List list, DragType dragType, c cVar, e eVar, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            list = dragInfo.dragItems;
        }
        if ((i6 & 2) != 0) {
            dragType = dragInfo.fromType;
        }
        if ((i6 & 4) != 0) {
            cVar = dragInfo.cancelCallback;
        }
        if ((i6 & 8) != 0) {
            eVar = dragInfo.dropCallback;
        }
        return dragInfo.copy(list, dragType, cVar, eVar);
    }

    public final List<DragItem> component1() {
        return this.dragItems;
    }

    public final DragType component2() {
        return this.fromType;
    }

    public final c component3() {
        return this.cancelCallback;
    }

    public final e component4() {
        return this.dropCallback;
    }

    public final DragInfo copy(List<DragItem> list, DragType dragType, c cVar, e eVar) {
        gi.k.m(list, "dragItems");
        gi.k.m(dragType, "fromType");
        gi.k.m(cVar, "cancelCallback");
        gi.k.m(eVar, "dropCallback");
        return new DragInfo(list, dragType, cVar, eVar);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof DragInfo)) {
            return false;
        }
        DragInfo dragInfo = (DragInfo) obj;
        return gi.k.d(this.dragItems, dragInfo.dragItems) && gi.k.d(this.fromType, dragInfo.fromType) && gi.k.d(this.cancelCallback, dragInfo.cancelCallback) && gi.k.d(this.dropCallback, dragInfo.dropCallback);
    }

    public final boolean from(Object obj) {
        gi.k.m(obj, SALogging.Constants.Detail.KEY_TYPE);
        if (obj instanceof HoneyState) {
            return this.fromType.from((HoneyState) obj);
        }
        if (obj instanceof HoneyType) {
            return this.fromType.from((HoneyType) obj);
        }
        if (obj instanceof OtherType) {
            return this.fromType.from((OtherType) obj);
        }
        if (obj instanceof Integer) {
            return this.fromType.from(((Number) obj).intValue());
        }
        return false;
    }

    public final c getCancelCallback() {
        return this.cancelCallback;
    }

    public final List<DragItem> getDragItems() {
        return this.dragItems;
    }

    public final e getDropCallback() {
        return this.dropCallback;
    }

    public final DragType getFromType() {
        return this.fromType;
    }

    public int hashCode() {
        return this.dropCallback.hashCode() + ((this.cancelCallback.hashCode() + ((this.fromType.hashCode() + (this.dragItems.hashCode() * 31)) * 31)) * 31);
    }

    public String toString() {
        return "DragInfo(dragItems=" + this.dragItems + ", fromType=" + this.fromType + ", cancelCallback=" + this.cancelCallback + ", dropCallback=" + this.dropCallback + ")";
    }

    public /* synthetic */ DragInfo(List list, DragType dragType, c cVar, e eVar, int i6, f fVar) {
        this(list, dragType, (i6 & 4) != 0 ? AnonymousClass1.INSTANCE : cVar, (i6 & 8) != 0 ? AnonymousClass2.INSTANCE : eVar);
    }
}
