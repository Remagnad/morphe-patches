package kotlinx.coroutines.internal;

import gi.k;
import java.util.ArrayList;
import kotlin.jvm.internal.f;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class InlineList<E> {
    private final Object holder;

    private /* synthetic */ InlineList(Object obj) {
        this.holder = obj;
    }

    /* JADX INFO: renamed from: box-impl, reason: not valid java name */
    public static final /* synthetic */ InlineList m238boximpl(Object obj) {
        return new InlineList(obj);
    }

    /* JADX INFO: renamed from: constructor-impl, reason: not valid java name */
    public static <E> Object m239constructorimpl(Object obj) {
        return obj;
    }

    /* JADX INFO: renamed from: constructor-impl$default, reason: not valid java name */
    public static /* synthetic */ Object m240constructorimpl$default(Object obj, int i6, f fVar) {
        if ((i6 & 1) != 0) {
            obj = null;
        }
        return m239constructorimpl(obj);
    }

    /* JADX INFO: renamed from: equals-impl, reason: not valid java name */
    public static boolean m241equalsimpl(Object obj, Object obj2) {
        return (obj2 instanceof InlineList) && k.d(obj, ((InlineList) obj2).m247unboximpl());
    }

    /* JADX INFO: renamed from: equals-impl0, reason: not valid java name */
    public static final boolean m242equalsimpl0(Object obj, Object obj2) {
        return k.d(obj, obj2);
    }

    /* JADX INFO: renamed from: forEachReversed-impl, reason: not valid java name */
    public static final void m243forEachReversedimpl(Object obj, c cVar) {
        if (obj == null) {
            return;
        }
        if (!(obj instanceof ArrayList)) {
            cVar.invoke(obj);
            return;
        }
        ArrayList arrayList = (ArrayList) obj;
        int size = arrayList.size();
        while (true) {
            size--;
            if (-1 >= size) {
                return;
            } else {
                cVar.invoke(arrayList.get(size));
            }
        }
    }

    /* JADX INFO: renamed from: hashCode-impl, reason: not valid java name */
    public static int m244hashCodeimpl(Object obj) {
        if (obj == null) {
            return 0;
        }
        return obj.hashCode();
    }

    /* JADX INFO: renamed from: plus-FjFbRPM, reason: not valid java name */
    public static final Object m245plusFjFbRPM(Object obj, E e3) {
        if (obj == null) {
            return m239constructorimpl(e3);
        }
        if (obj instanceof ArrayList) {
            ((ArrayList) obj).add(e3);
            return m239constructorimpl(obj);
        }
        ArrayList arrayList = new ArrayList(4);
        arrayList.add(obj);
        arrayList.add(e3);
        return m239constructorimpl(arrayList);
    }

    /* JADX INFO: renamed from: toString-impl, reason: not valid java name */
    public static String m246toStringimpl(Object obj) {
        return "InlineList(holder=" + obj + ')';
    }

    public boolean equals(Object obj) {
        return m241equalsimpl(this.holder, obj);
    }

    public int hashCode() {
        return m244hashCodeimpl(this.holder);
    }

    public String toString() {
        return m246toStringimpl(this.holder);
    }

    /* JADX INFO: renamed from: unbox-impl, reason: not valid java name */
    public final /* synthetic */ Object m247unboximpl() {
        return this.holder;
    }
}
