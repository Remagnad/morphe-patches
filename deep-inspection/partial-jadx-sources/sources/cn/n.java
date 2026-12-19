package cn;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public abstract class n extends uh.a {
    public static final int u0(Iterable iterable, int i6) {
        gi.k.m(iterable, "<this>");
        return iterable instanceof Collection ? ((Collection) iterable).size() : i6;
    }

    public static final ArrayList v0(ArrayList arrayList) {
        ArrayList arrayList2 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            nm.l.x0((Iterable) it.next(), arrayList2);
        }
        return arrayList2;
    }
}
