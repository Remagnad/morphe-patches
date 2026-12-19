package com.honeyspace.sdk.source.entity;

import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class StackedWidgetCallback {
    private e removeCallback;

    /* JADX INFO: renamed from: com.honeyspace.sdk.source.entity.StackedWidgetCallback$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements e {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        public AnonymousClass1() {
            super(2);
        }

        public final void invoke(int i6, WidgetItem widgetItem) {
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            invoke(((Number) obj).intValue(), (WidgetItem) obj2);
            return n.f17980a;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public StackedWidgetCallback() {
        this(null, 1, 0 == true ? 1 : 0);
    }

    public static /* synthetic */ StackedWidgetCallback copy$default(StackedWidgetCallback stackedWidgetCallback, e eVar, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            eVar = stackedWidgetCallback.removeCallback;
        }
        return stackedWidgetCallback.copy(eVar);
    }

    public final e component1() {
        return this.removeCallback;
    }

    public final StackedWidgetCallback copy(e eVar) {
        gi.k.m(eVar, "removeCallback");
        return new StackedWidgetCallback(eVar);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof StackedWidgetCallback) && gi.k.d(this.removeCallback, ((StackedWidgetCallback) obj).removeCallback);
    }

    public final e getRemoveCallback() {
        return this.removeCallback;
    }

    public int hashCode() {
        return this.removeCallback.hashCode();
    }

    public final void setRemoveCallback(e eVar) {
        gi.k.m(eVar, "<set-?>");
        this.removeCallback = eVar;
    }

    public String toString() {
        return "StackedWidgetCallback(removeCallback=" + this.removeCallback + ")";
    }

    public StackedWidgetCallback(e eVar) {
        gi.k.m(eVar, "removeCallback");
        this.removeCallback = eVar;
    }

    public /* synthetic */ StackedWidgetCallback(e eVar, int i6, f fVar) {
        this((i6 & 1) != 0 ? AnonymousClass1.INSTANCE : eVar);
    }
}
